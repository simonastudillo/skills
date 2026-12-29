# Skills personales

Skills para analizar cambios, preparar su implementación, desarrollar, revisar textos para clientes y revisar interfaces. Cada carpeta contiene un `SKILL.md` con las instrucciones de la skill.

## Instalación

Requiere Bash y las herramientas habituales `cp` y `mkdir`. En Windows, ejecutar desde **Git Bash**. En WSL, los destinos corresponden al usuario de Linux de esa sesión.

Desde esta carpeta:

```bash
# Revisar qué se copiará, sin modificar los destinos.
bash install-skills.sh --dry-run

# Instalar o actualizar las skills.
bash install-skills.sh

# Consultar la ayuda.
bash install-skills.sh --help
```

El script encuentra las carpetas que contienen `SKILL.md` y copia su contenido completo a:

| Destino | Uso |
| --- | --- |
| `~/.agents/skills/<nombre>/` | Skills personales para Codex |
| `~/.claude/skills/<nombre>/` | Skills personales para Claude Code |

También copia los agentes de `agents/`:

| Origen | Destino | Uso |
| --- | --- | --- |
| `agents/claude/*.md` | `~/.claude/agents/` | Agentes personales para Claude Code |
| `agents/codex/*.toml` | `~/.codex/agents/` | Agentes personales para Codex |

Codex puede descubrir las skills desde `~/.agents/skills`; no se replican en `~/.codex/skills`. Referencia: [documentación oficial de skills](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills).

La instalación sobrescribe archivos coincidentes y conserva otros archivos, skills y agentes del destino. No es una sincronización con eliminación. El script no copia el README, el instalador ni los metadatos Git del repositorio.

Después de modificar una skill o un agente en este repositorio, vuelve a ejecutar el instalador para actualizar las copias.

## Skills disponibles

Los ejemplos usan menciones `$nombre` para Codex. En Claude Code, usa `/nombre`. Los números de issue y rutas son ejemplos: reemplázalos por referencias de tu proyecto.

### project-init

Analiza el repositorio y prepara o actualiza `AGENTS.md` con contexto, convenciones, comandos y reglas de trabajo verificados. Presenta el contenido propuesto y solicita aprobación antes de escribirlo. Si el repositorio ya tiene un `CLAUDE.md`, propone importar `AGENTS.md` desde él para que Claude Code lea ambos. Pregunta si el proyecto usará el flujo backlog, refine y build, y lo documenta solo en ese caso. No cambia código ni ejecuta instalaciones o migraciones durante el análisis.

```text
$project-init analiza este repositorio y propone el AGENTS.md.
```

### backlog

Analiza un issue y la evidencia disponible: archivos, pasos de reproducción, logs o descripción del problema. Identifica el comportamiento actual, el esperado, el impacto y los cambios necesarios. Organiza el trabajo en un checklist de una o varias etapas con identificadores estables: `E1`, `E2`, etc.

Con publicación autorizada, mantiene un único comentario de backlog en el issue y lo actualiza en su lugar. Al actualizarlo, marca las etapas confirmadas por el código y sus comprobaciones, y anota las validaciones manuales pendientes. No modifica código ni crea commits.

```text
$backlog revisa el issue #120. El problema ocurre al exportar un reporte
sin resultados. Revisa src/reports/export.ts y los tests relacionados.
Analiza el impacto y define las etapas necesarias.
```

Para actualizar el checklist después de implementar:

```text
$backlog #120 actualiza el checklist.
```

### refine

Detalla una etapa del backlog: cambios concretos, archivos o componentes relevantes, condiciones de aceptación, pruebas por crear, verificación automática y validación manual a cargo de la persona. Si falta una decisión, marca la etapa como bloqueada. Investiga el código para dejar un contrato que build pueda ejecutar sin repetir las preguntas ya resueltas.

Mantiene un comentario independiente por etapa refinada en el issue: «Refine E1», «Refine E2», etc. Cada comentario contiene solo el detalle de su etapa y se actualiza en su lugar al revisarla, sin crear duplicados ni modificar las demás. No implementa código ni crea commits.

```text
$refine detalla E1 del issue #120 usando el backlog y el código actual.
```

### build

Implementa la etapa seleccionada según backlog y refine. Por defecto trabaja de forma autónoma: implementa, verifica, revisa el diff y crea el commit cuando el flujo lo autoriza. Solo consulta decisiones pendientes que bloqueen el trabajo o impliquen cambios relevantes de alcance. Las pruebas de navegador y demás validaciones manuales las realiza la persona: build entrega la lista y espera los resultados.

La ejecución cubre la etapa solicitada; para ejecutar varias etapas hay que indicarlo. Una tarea pequeña y suficientemente clara puede ejecutarse directamente, sin exigir un refinamiento formal.

```text
$build implementa E1 del issue #120 según backlog y refine.
```

Para revisar incrementos antes de continuar:

```text
$build implementa E1 del issue #120 en modo guiado.
```

Build no publica comentarios ni actualiza el checklist de GitHub. Sus commits usan `Refs #120` para avances y `Closes #120` cuando todo el issue está implementado y verificado, sin validaciones obligatorias pendientes. El cierre ocurre cuando el commit llega a la rama predeterminada. Si la última validación manual pasa cuando ya no quedan cambios por incluir en un commit, build avisa y pide autorización para cerrar el issue. Trabaja en la rama que indique `AGENTS.md`; si no hay una convención, pregunta antes de hacer commits en la rama predeterminada. Push, merge y despliegue requieren su propia autorización.

### email-client

Corrige ortografía, gramática y redacción de un texto para clientes, conservando su sentido y un tono empático, cordial y profesional. Entrega el correo revisado y una tabla de sugerencias de redacción. No envía el correo.

```text
$email-client revisa este correo para Ana. Contexto: ya corregimos el error
de exportación y necesitamos pedirle que pruebe nuevamente.

Texto: Hola Ana, corregimos lo del reporte, favor probar y nos avisas.
```

### unslop-ui

Revisa pantallas existentes con 50 criterios para detectar lo que las hace ver genéricas, recargadas o inconsistentes: decoración, textos, jerarquía, alineación y comportamiento. Por defecto solo informa; modifica código únicamente con autorización y solo en lo autorizado.

Trabaja en entornos locales o de prueba, nunca en producción. Es una revisión independiente que inicia la persona y no se ejecuta dentro de build. Conserva las confirmaciones de las acciones irreversibles.

```text
$unslop-ui revisa la pantalla de reportes en el entorno local.
```

Para aplicar cambios después del informe:

```text
$unslop-ui aplica los cambios 1, 3 y 4 del informe.
```

Origen: adaptada de [una/unslop-ui](https://github.com/una/unslop-ui), de Una Kravets, commit `c8b18b5`, con licencia [MIT](unslop-ui/LICENSE). Los ajustes locales están al final de su `SKILL.md`; actualizarla desde el original los sobrescribe.

## Agentes

### backlog

Aplica la skill backlog para ajustar un backlog existente a pedido de otra skill o del usuario. Es breve a propósito: las reglas están solo en `backlog/SKILL.md`. No ve la conversación, así que la solicitud debe incluir el issue, los ajustes con su evidencia, las decisiones del usuario y si autorizó publicar. Devuelve lo aplicado, lo rechazado y las preguntas pendientes.

## Flujo de desarrollo

1. **backlog:** comprender el problema y definir el checklist de etapas.
2. **refine:** detallar la etapa que se va a implementar.
3. **build:** ejecutar y verificar esa etapa.
4. **Persona:** realizar las validaciones manuales pendientes e informar el resultado.
5. **backlog:** actualizar el checklist cuando se solicite.
6. Repetir desde refine para las etapas restantes cuando se solicite.

El flujo es opcional: las skills están pensadas para trabajar en conjunto, pero una tarea pequeña y clara puede implementarse directamente.

Las skills no invocan automáticamente la siguiente salvo que el usuario lo pida. La excepción es refine, que puede pedir ajustes del backlog al agente `backlog`; los cambios de alcance los decide antes el usuario. No hay aprobaciones obligatorias por cada ciclo interno de implementación; el modo guiado permite introducir esas pausas cuando se necesitan.

Para autorizar una vez la publicación y los commits del flujo:

```text
Para el issue #120, autorizo mantener los comentarios de backlog y refine,
y crear los commits de las etapas que solicite a build. No hagas push.
```

Si esa autorización no existe, backlog y refine preparan el contenido antes de solicitar publicación; build completa los cambios y la verificación antes de pedir autorización para el commit. Una instrucción explícita como «no hagas commit» se respeta.

## Organización en GitHub

| Registro | Contenido | Responsable |
| --- | --- | --- |
| Descripción del issue | Solicitud original | Se conserva durante este flujo |
| Comentario `<!-- workflow:backlog -->` | Análisis, impacto y checklist de etapas | backlog |
| Comentario `<!-- workflow:refine:E1 -->` | Detalle exclusivo de E1, con título «Refine E1» | refine |
| Comentario `<!-- workflow:refine:E2 -->` | Detalle exclusivo de E2, con título «Refine E2»; igual para cada etapa adicional | refine |
| Commits vinculados al issue | Cambios implementados | build |

Cada etapa tiene su propio comentario de refine, lo que permite enlazar directamente a E2 sin recorrer el detalle de E1 y E3. Las revisiones actualizan el comentario existente de esa etapa, sin duplicar planes ni agregar reportes por ciclo. Build no marca casillas; backlog puede reconciliar el checklist en una revisión posterior autorizada, comprobando el código y la verificación.

GitHub es opcional: se puede trabajar con el mismo contenido en el chat o con contexto local. Para leer o publicar en GitHub debe existir acceso al repositorio mediante las herramientas disponibles.
