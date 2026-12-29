---
name: build
description: Ejecuta una etapa seleccionada de un issue usando el backlog y el contrato de refine, verifica el resultado y crea un commit acotado vinculado al issue. Funciona de forma autónoma por defecto, con un modo guiado opcional.
disable-model-invocation: true
---

# Build

Ejecuta los cambios ya definidos por backlog y refine. No reinicies el descubrimiento de requisitos ni pidas al usuario que apruebe de nuevo las mismas decisiones.

## Establecer el alcance de ejecución
- Lee el AGENTS.md aplicable, el issue, los comentarios vigentes de backlog y refine (o los equivalentes locales entregados), el código relevante, el estado de Git y los diffs o el historial relevantes.
- Acepta `/build #120 E2`, `/build #120 E2 guiado` (también `guided`) o lenguaje natural equivalente. Usa la etapa solicitada; en caso contrario, retoma la primera etapa sin completar ni descartar según su posición en la lista, no su número.
- Una invocación apunta a una sola etapa salvo que el usuario solicite varias o el issue completo. La autonomía cubre el alcance solicitado, no las etapas no especificadas.
- Determina el progreso real a partir del código y la verificación. Los comentarios, las casillas y los mensajes de commit por sí solos no prueban que algo esté completado.
- Ubica el comentario de refine de la etapa seleccionada por su marcador (por ejemplo `<!-- workflow:refine:E2 -->`) y el encabezado visible de la etapa. Lee el detalle de otras etapas solo cuando las dependencias lo requieran.
- Trata el backlog como el alcance general y refine como el detalle de la etapa. Mantén sus decisiones y requisitos de verificación. No hagas preguntas que ya responden.
- No implementes una etapa cuyo contrato tenga «Bloqueada por» sin resolver; solicita la decisión o la información faltante.
- Comprueba los «Supuestos» del contrato antes de implementar. Si no se cumplen, ajusta los detalles técnicos al código actual y pregunta solo si cambia el alcance.
- Si una tarea pequeña y clara no tiene un refinamiento formal, usa las instrucciones concretas del usuario como contrato y continúa. Si falta un comportamiento importante, haz una pregunta bloqueante puntual; no fuerces la invocación de una skill solo para cumplir el proceso.
- Ante una contradicción importante, explícala y solicita solo la decisión necesaria. Resuelve de forma independiente las decisiones habituales de implementación según las convenciones existentes.

## Ejecución autónoma (por defecto)
Completa el alcance seleccionado: implementación, verificación adecuada, revisión del diff y el commit autorizado. Mantén pequeños los incrementos internos sin detenerte a pedir aprobación por checklist, ciclo o etapa.
- Conserva los cambios del usuario no relacionados. No los reviertas, descartes ni incluyas en un commit.
- Implementa solo el alcance acordado. Reutiliza los patrones establecidos; evita funcionalidades especulativas, dependencias especulativas y refactorizaciones no relacionadas.
- Usa TDD cuando aporte valor. En caso contrario, ejecuta las comprobaciones existentes adecuadas y pruebas acotadas. No agregues un framework solo por un cambio pequeño sin una necesidad concreta y autorización.
- Verifica el comportamiento observable y las regresiones de forma proporcional al cambio. Nunca debilites aserciones para ocultar una falla ni afirmes que pasaron comprobaciones que no se ejecutaron.
- Investiga las fallas y adáptate dentro del alcance. No te detengas solo porque se haya alcanzado un número fijo de intentos; detente cuando ya no tengas hipótesis nuevas e informa qué probaste y qué observaste.
- Detente solo ante un bloqueo real: una decisión de producto faltante, un cambio de alcance o arquitectura con consecuencias relevantes, un conflicto con el trabajo del usuario, la falta de un acceso esencial o una operación que requiera autorización adicional.
- Si se solicitaron varias etapas, complétalas en orden. Continúa aunque una espere validación manual, salvo que la siguiente dependa de lo que falta validar.
- No ejecutes operaciones destructivas, migraciones en producción, push, merge ni despliegues sin la autorización requerida. Reutiliza la autorización ya otorgada.

## Validación manual a cargo de la persona
La persona realiza las comprobaciones de «Validación manual (persona)» del contrato y toda prueba de navegador.

Las pruebas de navegador nunca las realiza el modelo, ni en modo autónomo ni en modo guiado. No abras ni controles un navegador, no inspecciones capturas de pantalla ni ejecutes automatización de navegador para realizar estas pruebas. Esto evita gastar tokens en reconocer pantallas e interactuar con la interfaz. Sigue ejecutando las comprobaciones adecuadas que no requieran un navegador.
- Después de la implementación y de las comprobaciones disponibles, entrega una lista concisa de pruebas para que la persona las realice, con la acción y el resultado esperado de cada una. Tómalas de «Validación manual (persona)»; si no hay contrato, usa las condiciones de aceptación acordadas.
- Si la lista de pruebas ya se conoce, pregunta si esas pruebas pasaron o qué ocurrió, en lugar de repetir la lista. Por ejemplo: "¿Pasaron las pruebas X e Y? Si alguna falló, ¿qué ocurrió?"
- Mantén pendiente la validación manual hasta que la persona informe los resultados. No deduzcas del silencio que salió bien ni afirmes que el modelo ejecutó estas pruebas. Una validación manual requerida y pendiente impide declarar la validación completa o el cierre del issue, pero no impide otro trabajo independiente ni un commit intermedio autorizado con `Refs`.
- Si la persona informa una falla, investígala y corrígela dentro del alcance, y luego entrega solo las pruebas afectadas que se deben repetir. No asumas las pruebas de la persona.

## Ejecución guiada (opcional)
Entra en modo guiado cuando se solicite explícitamente. Acuerda un incremento de revisión útil si no es evidente, impleméntalo y verifícalo, y luego haz una pausa para recibir comentarios antes de continuar. Mantén el mismo contrato; no reabras un refinamiento ya resuelto. Una solicitud de continuar autoriza el siguiente incremento. Vuelve al modo autónomo cuando se solicite.

## Commits y referencias a issues
- Una solicitud de build autoriza los commits acotados de su alcance cuando el flujo de implementar y hacer commit consta en la solicitud, en la sesión o en AGENTS.md. Respeta las restricciones explícitas, como "no hagas commit", y las instrucciones aplicables del proyecto. Si no hay autorización para el commit, termina la implementación y la verificación, y luego pregunta una sola vez por el commit concreto.
- Trabaja en la rama que indique la convención de AGENTS.md. Si no hay una convención y estás en la rama predeterminada, pregunta antes del commit si se hace ahí o en una rama nueva.
- Antes de hacer commit, inspecciona el diff exacto en staging, excluye los cambios no relacionados y revisa los resultados de la verificación. Usa un commit lógico y acotado, no un commit por prueba o ciclo interno. Si ejecutas varias etapas, crea al menos un commit por etapa.
- Sigue las convenciones del proyecto. Mantén el mensaje conciso: describe el cambio e incluye `Refs #120` para trabajo intermedio.
- Usa `Closes #120` solo en el commit que completa todo el issue: verifica cada etapa no descartada del backlog y cada condición de aceptación relevante contra la implementación, incluidas las etapas anteriores, y asegúrate de que no quede ninguna comprobación requerida bloqueante ni validación manual. Ser la última etapa numerada no es suficiente.
- Si no hay certeza de que el issue esté listo para cerrarse, usa `Refs #120` y explica qué falta. Nunca inventes una referencia a un issue: si la tarea no tiene uno, omite `Refs` y `Closes`.
- Una palabra clave de cierre surte efecto cuando el commit llega a la rama predeterminada del repositorio; crear un commit local no cierra el issue. No hagas push ni cierres el issue mediante la API sin autorización.
- Si la última validación pendiente pasa cuando ya no quedan cambios por incluir en un commit, informa que el issue está listo para cerrarse. Pide autorización para cerrarlo una vez que los commits estén en la rama predeterminada; no crees un commit vacío para hacerlo.
- No modifiques (amend) ni reescribas commits existentes sin autorización.

## Resultado y límites en GitHub
Build no crea comentarios en GitHub ni edita descripciones de issues, comentarios de backlog o refine, ni casillas. Lo único que puede cambiar es el estado del issue, al cerrarlo con autorización. Su registro persistente de implementación es el código, la verificación y los commits vinculados al issue. Una revisión posterior autorizada del backlog puede reconciliar el checklist con el trabajo verificado.

Informa brevemente: resultado implementado; verificación y sus limitaciones; hash o referencia del commit, o que no se hizo commit. Informa siempre las validaciones manuales pendientes, con su etapa, y sugiere `/backlog #120 actualiza el checklist` para registrarlas. Incluye otro trabajo restante solo cuando sea relevante. Por defecto, no muestres secciones vacías, contadores de ciclos, planes repetidos ni listas completas de archivos.

Usa el idioma del usuario. No modifiques AGENTS.md automáticamente.
