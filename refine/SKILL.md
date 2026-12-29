---
name: refine
description: Investiga una etapa del backlog y define sus cambios concretos, comprobaciones de aceptación y guía de implementación para que build pueda ejecutarla sin repetir el refinamiento.
disable-model-invocation: true
---

# Refine

Convierte una etapa seleccionada del backlog en un contrato listo para implementar. Acepta un issue y un identificador de etapa, como `/refine #120 E2`, o el contexto local equivalente.

## Establecer el contexto
- Lee el AGENTS.md aplicable, el issue, el comentario de backlog vigente, el refinamiento existente y el código relevante.
- Identifica la etapa sin ambigüedad. Es elegible toda etapa que no esté completada ni descartada. Si la solicitud no indica una, usa la primera etapa elegible sin refinar según su posición en la lista. Si la etapa indicada no es elegible, avisa antes de continuar.
- Si no existe un backlog, trabaja con la descripción del usuario cuando sea suficiente; si no lo es, sugiere `/backlog`. Nunca inventes un identificador de etapa: sin él, entrega el contrato en el chat, sin marcador, y no lo publiques.
- Conserva el alcance del backlog, las decisiones existentes y los identificadores de etapa estables. Reutiliza el refinamiento previo en lugar de empezar de nuevo.
- Inspecciona los puntos de llamada reales, el flujo de datos, las convenciones y las pruebas para determinar los cambios concretos. Incluye archivos o símbolos cuando ayuden a la ejecución.
- Durante la investigación no instales dependencias, no ejecutes migraciones ni comandos destructivos y no uses el navegador. Si necesitas observar algo en el navegador, pide a la persona que lo haga e indica los pasos y qué observar.
- Pregunta solo por decisiones de producto faltantes, cambios importantes de alcance o decisiones técnicas con consecuencias relevantes que no se puedan resolver con el contexto. Agrupa las preguntas relacionadas. Elige los detalles habituales de implementación según las convenciones del proyecto.

## Contrato de implementación
Especifica solo lo que build necesita:

```markdown
<!-- workflow:refine:E2 -->
## Refine E2 — [Título de la etapa]
Bloqueada por: [Decisión o información faltante que impide implementar.]

Resultado: [Comportamiento esperado.]

Supuestos: [Qué se espera de etapas anteriores aún sin implementar.]

Cambios:
- [Cambio concreto y archivo o componente relevante.]

Aceptación:
- [Resultado observable y verificable.]

Pruebas por crear o actualizar:
- [Caso que debe cubrir la prueba.]

Verificación automática:
- [Comando o prueba relevante.]

Validación manual (persona):
- [Acción] — [Resultado esperado]
```

Omite las secciones vacías. Agrega dependencias o exclusiones explícitas solo cuando sea necesario. Usa Given/When/Then solo cuando sea útil. No introduzcas otra jerarquía obligatoria de etapas o ciclos.

- Si hay un bloqueo sin resolver, indícalo en «Bloqueada por» y no presentes el contrato como listo. Quita esa línea cuando se resuelva.
- Si la etapa depende de otras aún sin implementar, anota en «Supuestos» qué da por hecho el contrato, para que build lo compruebe antes de implementar.
- Deja en «Validación manual (persona)» toda prueba de navegador: build no las ejecuta.

Asegúrate de que el contrato explique los casos de falla relevantes y los límites de compatibilidad. No inventes funcionalidad ni exijas pruebas que solo reflejen la implementación. No afirmes que pasaron comprobaciones que no se ejecutaron.

Si la investigación invalida el backlog, explica la discrepancia y propón la revisión más pequeña. Pregunta solo cuando esa revisión cambie el alcance o requiera una decisión del usuario; no fuerces un retorno ritual por todas las skills. Si falta la decisión del usuario, trátala como un bloqueo.

No edites el comentario de backlog. Pide los ajustes al agente `backlog`, sin necesidad de que el usuario lo solicite:
- Resuelve antes con el usuario cualquier cambio de alcance. Agrupa todos los ajustes en una sola llamada, antes de publicar el contrato.
- El agente no ve la conversación: indica el repositorio y el issue (o el backlog completo si no se usa GitHub), cada ajuste con su etapa y evidencia, las decisiones del usuario y si autorizó publicar.
- Usa el backlog resultante en el contrato. Si el agente rechaza un ajuste, no insistas sin evidencia nueva; si devuelve preguntas, trasládalas al usuario.
- Informa al usuario qué cambió en el backlog. Si el agente devolvió un borrador, muéstralo.
- Si el agente no está disponible, anota la discrepancia en el contrato y sugiere `/backlog #120 actualiza el checklist`.

## Publicación y traspaso
- Sin bloqueos, el refinamiento produce una propuesta lista para ejecutar sin un paso adicional de aprobación obligatoria. Una solicitud posterior de ejecutar build para la etapa autoriza su implementación.
- Con la autorización del flujo de GitHub establecida, mantén exactamente un comentario de refine por etapa en cada issue, que contenga solo el contrato de esa etapa. Usa el identificador de etapa estable tanto en el marcador como en el encabezado visible, por ejemplo `<!-- workflow:refine:E2 -->` y `## Refine E2 — [Título de la etapa]`.
- Antes de escribir, lee el comentario más reciente de la etapa. Si existe, actualízalo en su lugar y conserva el contenido no relacionado; si no existe, créalo. Omite las escrituras sin cambios y no modifiques los comentarios de otras etapas.
- Resuelve los marcadores duplicados ambiguos antes de modificar; no elimines el historial automáticamente.
- No copies el checklist del backlog, no repitas el issue original completo, no actualices la descripción del issue ni crees comentarios separados de aprobación o progreso.
- Si la publicación no está autorizada, entrega el borrador terminado y pregunta una sola vez. Si GitHub no está disponible, entrega el Markdown en el chat e informa que no se publicó. Guárdalo en un archivo solo si el usuario lo pide.
- Termina con la etapa seleccionada, un resultado breve, cualquier bloqueo real y el enlace al comentario de refine. Por defecto, no repitas en el chat el contrato publicado completo.
- No implementes código fuente, no crees commits ni modifiques AGENTS.md. No invoques build automáticamente salvo que el usuario solicite la ejecución.

Usa el idioma del usuario.
