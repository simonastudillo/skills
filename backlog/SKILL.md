---
name: backlog
description: Analiza un issue de software y la evidencia que lo respalda, y luego planifica resultados pequeños y verificables de forma independiente para refine y build. Úsala solo cuando el usuario la pida o desde el agente backlog.
---

# Backlog

Analiza el issue antes de dividir el trabajo. El resultado es un checklist de etapas accionable, no una colección de historias de usuario obligatorias.

Acepta `/backlog #120`, `/backlog #120 actualiza el checklist` o lenguaje natural equivalente. Si el issue ya tiene un backlog, actualízalo en lugar de empezar de nuevo.

## Investigación
- Lee las instrucciones de AGENTS.md aplicables y el código relevante. No modifiques las instrucciones del proyecto ni el código fuente.
- Acepta una URL o número de issue, referencias a archivos, pasos de reproducción, logs, capturas de pantalla o una descripción local. Verifica la identidad del repositorio y del issue cuando uses GitHub.
- Lee el issue y la discusión relevante, incluidos los comentarios de backlog y refine existentes. Reutiliza las decisiones ya tomadas.
- Rastrea el comportamiento actual usando la evidencia entregada: qué ocurre, qué se espera, puntos de entrada afectados, componentes, datos y consumidores relevantes.
- Distingue los hechos observados de las causas sospechadas. No afirmes haber reproducido el problema ni encontrado una causa raíz sin evidencia.
- Identifica los cambios mínimos necesarios, las dependencias y los riesgos de regresión. Investiga solo lo que afecta a la solicitud.
- Durante la investigación no instales dependencias, no ejecutes migraciones ni comandos destructivos y no uses el navegador. Si reproducir el problema requiere el navegador, pide a la persona que lo haga e indica los pasos y qué observar.
- Haz juntas únicamente las preguntas cuyas respuestas cambien el alcance de forma importante o bloqueen el análisis. Resuelve los detalles técnicos desde el repositorio cuando sea posible. Registra para refine las dudas no bloqueantes.

## Checklist de etapas
Comienza con el comportamiento funcional más pequeño que se pueda ejercitar desde un punto de entrada relevante. Ordena las etapas posteriores según dependencias reales. Una corrección pequeña puede necesitar solo E1.
- Agrupa en la misma etapa las capas necesarias para cada resultado. Por ejemplo, una página de listado mínima puede incluir su ruta y su vista, y una etapa posterior puede agregar el listado real con su endpoint, consulta y paginación. Un prerrequisito técnico merece su propia etapa solo si tiene un resultado verificable de forma independiente y debe entregarse por separado.
- Separa los resultados que se puedan completar y probar por separado. En un módulo de gestión, la creación, la edición y la eliminación pueden ser una etapa cada una. Posterga los filtros opcionales o las validaciones adicionales si se pueden probar por separado. Incluye las validaciones necesarias para el comportamiento correcto en la etapa que lo introduce.
- Asigna a cada etapa un identificador estable, un resultado observable y una comprobación breve que indique qué ejercitar y qué debería ocurrir. Incluye una dependencia real solo cuando sea útil. Si el resultado no se puede comprobar con la etapa y sus predecesoras, reagrupa el trabajo. Deja los casos de prueba y los comandos para refine.
- Incluye en la misma etapa la escritura o actualización de las pruebas necesarias para el resultado y la ejecución de las comprobaciones relevantes. Una etapa está completa cuando pasan sus comprobaciones requeridas. Incluye una etapa de verificación separada solo para un requisito específico que abarque varias etapas y no se pueda verificar antes.

Al actualizar un backlog existente:
- Conserva los identificadores: no renumeres las etapas ni reutilices identificadores. Una etapa nueva recibe el siguiente número libre.
- El orden de ejecución lo da la posición en la lista, no el número. Ubica cada etapa nueva donde corresponda según sus dependencias.
- Conserva las etapas completadas. Deja las descartadas en la lista, tachadas y con un motivo breve.
- Marca una etapa como completada solo si el código y sus comprobaciones requeridas lo confirman; un mensaje de commit no basta.
- Si a una etapa implementada le falta una validación manual requerida, no la marques; anota en ella qué validación está pendiente. Márcala cuando la persona informe que pasó.

Usa este formato compacto y omite las secciones vacías:

```markdown
<!-- workflow:backlog -->
## Backlog
[Problema y comportamiento esperado, brevemente.]

Impacto: [Componentes o archivos relevantes y cambios necesarios.]

- [ ] E1. [Resultado] — [Comprobación y resultado esperado]
- [ ] E2. [Resultado] — [Comprobación y resultado esperado]

Pendiente: [Solo preguntas relevantes sin resolver.]
```

## Decisiones y publicación
- Una instrucción de analizar un issue autoriza la investigación y la preparación de su backlog. No agregues una ceremonia de aprobación aparte para el checklist.
- Presenta una propuesta como propuesta; nunca etiquetes decisiones del usuario como aprobadas sin evidencia. Pregunta antes de adoptar un cambio importante de alcance. Nunca inventes reglas de negocio; pregunta si falta una.
- Cuando el usuario haya autorizado el flujo de GitHub, mantén exactamente un comentario de backlog en ese issue, identificado por `<!-- workflow:backlog -->`. Actualiza ese comentario en su lugar y omite las escrituras sin cambios. Esta autorización del flujo puede darse una vez y reutilizarse.
- Antes de la primera publicación, verifica la autorización en la solicitud o en el contexto establecido de la sesión. Si falta, entrega el borrador terminado y pregunta una sola vez si se publica.
- Conserva el contenido no relacionado del comentario. Si existen varios comentarios coincidentes y no está claro cuál es el propio o el vigente, resuelve esa ambigüedad antes de escribir. No elimines comentarios históricos automáticamente.
- La descripción del issue sigue siendo la solicitud original; este comentario contiene el checklist de etapas vigente. No lo copies en la descripción ni agregues comentarios de aprobación o historial.
- No crees issues padre ni sub-issues en función de la cantidad de etapas. Los issues nuevos requieren una necesidad concreta y autorización.
- Si GitHub no está disponible, entrega el mismo Markdown en el chat e informa que no se publicó. Guárdalo en un archivo solo si el usuario lo pide.

## Traspaso
Refine especifica las comprobaciones de aceptación de una etapa seleccionada. Build implementa la etapa, agrega o actualiza las pruebas necesarias, ejecuta las comprobaciones automatizadas relevantes e informa al terminar las validaciones manuales pendientes; backlog las anota en la etapa cuando se actualiza. No invoques automáticamente ninguna de las dos skills salvo que se solicite. Termina con el enlace al comentario de backlog, si se publicó, y el identificador de la siguiente etapa. No repitas en el chat el comentario publicado completo salvo que sea útil o se solicite.

Usa el idioma del usuario. No crees commits ni modifiques código fuente.
