#!/usr/bin/env bash
# Instala las carpetas con SKILL.md y los agentes de agents/claude y agents/codex.
# No copia .git ni otros archivos del repositorio.
# Uso: bash install-skills.sh [--dry-run]
set -euo pipefail

dry_run=false
case "${1:-}" in
  '') ;;
  --dry-run) dry_run=true ;;
  -h|--help)
    printf 'Uso: bash %s [--dry-run]\n' "$0"
    exit 0 ;;
  *) printf 'Opcion desconocida: %s\n' "$1" >&2; exit 1 ;;
esac
if (( $# > 1 )); then
  printf 'Demasiados argumentos.\n' >&2
  exit 1
fi

source_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
: "${HOME:?HOME debe indicar la carpeta del usuario}"
shopt -s nullglob
skills=()
for directory in "$source_dir"/*/; do
  [[ -f "${directory}SKILL.md" ]] && skills+=("${directory%/}")
done
if (( ${#skills[@]} == 0 )); then
  printf 'No se encontraron skills en %s\n' "$source_dir" >&2
  exit 1
fi

for destination in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
  if [[ "$dry_run" == false ]]; then
    mkdir -p -- "$destination"
  fi
  for skill in "${skills[@]}"; do
    name="${skill##*/}"
    printf '%s -> %s/%s\n' "$skill" "$destination" "$name"
    if [[ "$dry_run" == false ]]; then
      mkdir -p -- "$destination/$name"
      cp -R -- "$skill/." "$destination/$name/"
    fi
  done
done

# Copia los agentes de una herramienta: install_agents <destino> <archivos...>
agent_count=0
install_agents() {
  local destination="$1" agent
  shift
  if (( $# == 0 )); then
    return 0
  fi
  if [[ "$dry_run" == false ]]; then
    mkdir -p -- "$destination"
  fi
  for agent in "$@"; do
    printf '%s -> %s/%s\n' "$agent" "$destination" "${agent##*/}"
    if [[ "$dry_run" == false ]]; then
      cp -- "$agent" "$destination/"
    fi
    agent_count=$((agent_count + 1))
  done
}
install_agents "$HOME/.claude/agents" "$source_dir"/agents/claude/*.md
install_agents "$HOME/.codex/agents" "$source_dir"/agents/codex/*.toml

if [[ "$dry_run" == true ]]; then
  printf 'Simulacion: no se copio nada. '
fi
printf 'Listo: %s skills por destino y %s agentes.\n' "${#skills[@]}" "$agent_count"
# Actualiza archivos coincidentes; conserva otras skills, agentes y archivos del destino.
# No elimina instalaciones antiguas de story/pair. En ~/.codex solo escribe en agents/.
