---
name: unslop-ui
description: Find and report the 50 habits that make an interface look AI-generated - decoration without meaning, beige pages and default fonts, wordy or hyped copy, vague errors, too many competing buttons and badges, uneven alignment, spacing and corners, screens that don't match each other, layout shift, needless toasts and fade-ins, half-clickable rows, stacked dialogs, mismatched loading states. Reports by default and changes code only with the user's authorization. Use only when the user asks for this skill or asks to unslop a UI. For motion use the animation skills; this one is about what is on the screen.
disable-model-invocation: true
---

# Unslop UI

50 things that make an interface look AI-generated, and how to fix them. Based on gokhan's video series "How to unslop your UI" (x.com/gkurttech).

If something on the screen isn't useful, remove it. Keep the rest consistent, and make it fit the product.

## Limits

- **Report by default.** Look, measure and report, without changing any file. Edit only after the user authorizes it, and only what they authorized. Asking to review or unslop a screen is not authorization to edit. An explicit instruction to apply changes is, for those changes.
- **Local or test environments only.** Never open, submit or force errors on production screens. Before saving anything or provoking a failure, check that the app is not connected to production data or services, even when it runs locally. If you can't tell, ask. With no safe environment, work from the code and from screenshots the user provides, and list the rest under "Not checked".
- **Not part of build.** Don't run this inside the `build` skill. It is a separate review that the user starts.
- **Keep confirmations on irreversible actions.** Never remove or weaken one, or propose doing so.

## How to run it

1. **Look before reading code.** In a local or test environment, open every screen at the widths people really use, in light and dark. Include the states nobody screenshots: empty, loading, filtered to nothing, one item, very long names, a failed save, a form with an error. Then put the main screens side by side: some faults only show between screens.
2. **Measure, don't eyeball.** Read element positions from the page (`getBoundingClientRect`) and list left edges, right edges and the gaps between neighbours. List corner radii too. Uneven spacing shows up as numbers that should match and don't.
3. **Go through the five groups below in order.** "Do this" is what to propose. Deleting comes first, so you don't propose aligning something that should go.
4. **Take a second pass that only looks for things to delete.** Ask of each remaining element: would anyone miss it? Propose removing what no one would.
5. **Report** the findings by screen, name anything to leave alone on purpose, and ask which changes to apply. Stop here until the user authorizes them.
6. **Apply only the authorized changes.**
7. **Check again** in the same widths and states, and confirm nothing useful went missing. Removing text from the screen must not remove a control's accessible name. Then report what changed.

**What the user chose wins.** If they asked for a color, a font, a layout or a wording, or picked it from options, keep it and mention the conflict instead of overriding it. Never remove information or a feature just to look cleaner. If a fix would, propose it.

## 1. Decoration

| # | The tell | Do this | Leave it when |
| --- | --- | --- | --- |
| 1 | A colored stripe down the left of rows or cards | Drop it. Separate with space or a quiet fill | The color is a real key, like a calendar's own colors |
| 2 | Gradients, glows and colored shadows on cards, text or buttons | One flat color | It is a mask that hints at more to scroll |
| 3 | Emoji standing in for icons | One set of line icons, same size and stroke | The person typed the emoji |
| 4 | A sparkle icon on anything a model does | Name the action in words, no icon | Never |
| 5 | Pulsing "live" dots on things that aren't live | Show one only on what is happening right now | It reflects real state that updates |
| 6 | Different colors for icons, tags or subtitles just for variety | Neutral by default. Color means one thing: selected, urgent, wrong | The color itself is the data |
| 7 | Boxes inside boxes, and a border around every group | Group with space and a heading. At most one line between groups | A dense table needs its rules |
| 8 | Illustrated or generated stand-ins where a photo belongs | A real photo, or a plain empty space that offers to add one | Never invent a picture of a real thing |
| 9 | An arrow after the words on a button | Just the words | A chevron on a row that opens something, or ↗ on a link that leaves the app |
| 10 | Grid lines or dots behind a page or a hero | A plain background | The grid is a tool, as on a drawing canvas or a chart |
| 11 | 01, 02, 03 beside things that have no order | Drop the numbers | They are real steps, done in that order |
| 12 | A cream page, serif headings and a terracotta button, whatever the product is | Take the colors and type from the subject itself | It is the brand's own look |
| 13 | The font and icons every generator starts with, unchanged (often Inter and Lucide) | A typeface that suits the subject, and icons as heavy as its strokes | The app should feel native to its platform, so it uses the system font |

## 2. Words

| # | The tell | Do this | Leave it when |
| --- | --- | --- | --- |
| 14 | A helper line under every title and field that repeats the label | Delete it | It answers something people really get wrong |
| 15 | Slogans as headings ("Room to breathe") | Name the thing: Storage, Backups, Files | It is a marketing headline, and even then be plain |
| 16 | Hype words: supercharge, elevate, seamless, effortless, cutting-edge | Say what it does and stop | Never |
| 17 | A small pill or tracked capitals above the heading | Delete it | Never |
| 18 | Buttons called Submit, OK or Confirm | Verb plus object: Send invite, Archive class | Cancel and Close already say what they do |
| 19 | Pilcrows, section signs, dashes and trailing dots used for style | Plain punctuation, or two sentences | A range like 34–36, or a minus sign |
| 20 | Stats nobody measured ("6,836+ happy customers") | Show real content, or nothing | The number comes from data you can point to |
| 21 | The same kind of value written several ways: dates, money, units | One format for each kind, everywhere | The original wording is a quote |
| 22 | "Oops! Something went wrong" | Say what happened, mark the thing at fault, and make the button the way out: "This photo is over 10 MB", Choose another photo | The cause is unknown. Then say what is safe: "Not saved. Your text is still here" |
| 23 | The system's words on screen: device IDs, error codes, "Initiate sync" | The words people use themselves: "Hallway lamp", "Update now" | The readers are experts and the term is theirs |
| 24 | "Good morning, Sam!" and a line about what is happening today | Start with the content, under a heading that says what is there: "3 orders to pack" | Never |

## 3. Hierarchy

| # | The tell | Do this | Leave it when |
| --- | --- | --- | --- |
| 25 | Several filled buttons competing in one view | One filled button for the main action. The rest quiet | - |
| 26 | A status badge on every row | Badge only the exceptions. Normal needs no label | People scan for that status all day |
| 27 | A new font size for every element | Three or four sizes. Use weight and color for the rest | Inputs on phones stay at 16px or more, or iOS zooms in |
| 28 | Stats, filters and metadata nobody asked for | Second pass: delete until the main content comes first | The filter is how people find things |
| 29 | One setting is a switch, the next a checkbox, the next a menu | One component for one kind of job | The choices really differ |
| 30 | Placement that ignores how good apps do it, like a total far from the pay button | Look at three real apps that do this job, then follow what they share | - |
| 31 | A page of evenly sized text, with nothing to look at first | One strong anchor made from real content: a photo, a map, a chart, the number people came for | Lists, settings and forms, where people scan for one row |
| 32 | A "Quick actions" box far from the things it changes | Put each control on the row it changes | It acts on the whole page, or on several chosen items |
| 33 | A long list of famous brands by name, each with its own Connect button | A grid of their official logos, where each logo is the button. Keep the name for screen readers and on hover | The logo isn't widely known. Then show the name too |

## 4. Alignment

| # | The tell | Do this | Leave it when |
| --- | --- | --- | --- |
| 34 | Left edges, field widths and buttons that are 1 to 8px apart | One left edge and one right edge per column. Zero difference, measured | - |
| 35 | Content that gets wider or narrower from page to page | The same width and side margins on every page and tab | - |
| 36 | Gaps that vary for no reason | Pick a short scale (4, 8, 12, 16, 24, 32). Same relationship, same gap | - |
| 37 | Screens that look like different apps: one title centered and the next not, other button shapes, other row heights | Same title size and place, same rows, same button shape and place, same use of capitals | - |
| 38 | Numbers in a column that start at the left, so the decimal points wander | Align right, same number of decimals, `font-variant-numeric: tabular-nums` | The number is a name, like a phone or order number |
| 39 | A rounded card holding pictures and buttons with unrelated corners | Inner radius = outer radius minus the gap between them, the same for everything at that level | The gap is wider than the outer radius. Then use one small radius |
| 40 | Facts strung on one line with dots, bars or slashes | Give each fact its own column or line. Put the one people compare, like the price, at the right edge | Breadcrumbs, dates and fractions |
| 41 | Text wrapped into a narrow strip because a wide control sits beside it | Give the text the width. Use a smaller control, such as a menu, or move it below | - |
| 42 | The same gap everywhere, so a label is as close to the field above as to its own | Three distances: small inside a pair, medium between items, large between groups, such as 8, 16 and 32 | - |

Watch for the usual causes: an empty wrapper that still takes part in a flex or grid `gap`, a `min-height` kept for something hidden, paddings from two parents adding up, and optical extras such as a 2px inset on text under a picture.

## 5. Behavior

| # | The tell | Do this | Leave it when |
| --- | --- | --- | --- |
| 43 | Only a small "View" link or the picture is clickable | The whole row or card opens it, with other controls inside still working on their own | - |
| 44 | Rows that give no sign they can be clicked | A quiet fill under the pointer, across the full row. Only for devices that hover | - |
| 45 | A dialog that opens another dialog | Do the step in place, inside the first one. For actions that can be undone, offer undo instead of "Are you sure?" | The action can't be undone. Always keep its confirmation |
| 46 | Things that move when a picture, button or message arrives | Reserve the final size when it is sure to come. When it may never come, take no space at all | - |
| 47 | A spinner, then blocks, then bars, then content. Or "Nothing here" shown before loading ends | One placeholder in the shape of the real content, then the content. Show the empty state only after loading | - |
| 48 | A "Success!" message for something people just saw happen | Nothing. The switch that moved is the message | The result is out of sight, can be undone, or failed |
| 49 | Every section fading or sliding in on scroll | Show it at once | The motion answers something the person did |
| 50 | Filters, search and tabs that are lost on reload and can't be shared | Keep them in the address, read them back on load, and make Back work. Always validate the parameters, as below | There is no address, as in a native app: remember the last view instead |

**Data in the address:**

- The system must never put personal data there on its own: RUT, name, email, phone, or a token that identifies someone. Use an internal identifier that reveals nothing.
- What the person entered themselves, such as a search term or a filter, may go there.
- Always validate every parameter when reading it, wherever it came from: type, length and allowed values, on the server too. Escape it when showing it, use parameterized queries, and check that the user may see the record it points to. Ignore or replace invalid values with the default.

Also in the videos' spirit: a scrollbar should be thin, quiet and never push content sideways (`scrollbar-width: thin`, `scrollbar-gutter: stable`).

## Quick searches

Starting points, not proof. Check each hit on the screen. Search the languages the interface uses, ignoring case. For Spanish, also try without accents and with HTML entities (`salió`, `salio`, `sali&oacute;`).

| Looking for | Search for |
| --- | --- |
| Stripes | `border-left:`, `border-inline-start`, `border-l-` |
| Gradients and glows | `linear-gradient`, `radial-gradient`, `bg-gradient`, `background-clip: text`, `blur-3xl` |
| Grid backgrounds | `background-size` next to a gradient with `1px, transparent 1px` |
| Beige and default looks | `#F4F1EA`, `#FAF7F2`, `#D97757`, a serif on headings only, `Inter`, `lucide` |
| Too many sizes | every distinct `font-size`, then count them |
| Unrelated corners | every distinct `border-radius`, `rounded-`, then compare parent and child |
| Capitals | `text-transform: uppercase`, `letter-spacing: .1em`, `tracking-wide` |
| Characters as icons | `✓ ✕ × ★ → ✨ •` inside markup or strings |
| Separators | `·`, `•` or a spaced `\|` or `/` in strings, `.join(' · ')` |
| False steps | `01`, `02`, `padStart(2` near an index |
| Vague buttons | `>Submit<`, `>OK<`, `>Confirm<`, `'Submit'`. Spanish: `>Enviar<`, `>Aceptar<`, `>Confirmar<`, `>Procesar<`, `'Enviar'`, `value="Enviar"` |
| Vague links | `>View<`, `>Click here<`. Spanish: `>Ver<`, `>Ver más<`, `clic aquí`, `click aquí` |
| Hype | `supercharge`, `elevate`, `seamless`, `effortless`. Spanish: `potencia tu`, `impulsa tu`, `sin esfuerzo`, `sin complicaciones`, `de vanguardia`, `revolucionari` |
| Vague errors | `Something went wrong`, `Oops`, `try again later`. Spanish: `Algo salió mal`, `Ups`, `Ocurrió un error`, `Ha ocurrido un error`, `Error inesperado`, `intente nuevamente`, `inténtalo de nuevo`, `más tarde` |
| Greetings | `Good morning`, `Welcome back`. Spanish: `Buenos días`, `Buenas tardes`, `Buenas noches`, `Bienvenid`, `¡Hola` |
| Needless messages | `toast.success(`, `Success!`, `successfully`. Spanish: `con éxito`, `exitosamente`, `correctamente`, `¡Listo!`, `¡Éxito!` |
| Fade-ins | `whileInView`, `IntersectionObserver`, `data-aos`, `fade-in-up` |
| Loose numbers | amounts in tables without `tabular-nums` and right alignment |
| Stacked dialogs | every place that opens a dialog, and what may already be open there |
| Missing hover | clickable elements with no `:hover` rule inside `@media (hover: hover)` |
| Lost filters | filter state that never reaches `URLSearchParams`, `history.replaceState` or the router |
| Mixed units | `yd` and `yards`, `min` and `minutes`, `toLocaleDateString` options that differ. Spanish: `hrs` and `horas`, `kg` and `kilos`, `$1.000` and `$1,000`, `dd-mm-yyyy` and `dd/mm/yyyy` |

## Report format

- **Proposed:** numbered, so the user can pick. Screen, what is wrong in a few words, what it should be. This is the default report, with nothing changed yet.
- **Fixed:** only after authorized changes. Screen, what was wrong, what it is now.
- **Left alone:** what, and why (the user chose it, or it carries meaning).
- **Not checked:** real devices, or states you could not reach.

## Origin

Adapted from [una/unslop-ui](https://github.com/una/unslop-ui) by Una Kravets, commit `c8b18b584a1af490132067fb710a87f09b183c40` (2026-12-29), under the MIT license in [LICENSE](LICENSE).

Local changes: manual invocation, report by default, local or test environments only, not run inside `build`, confirmations kept on irreversible actions, rules for data in the address, and searches in Spanish. Updating from the original overwrites them, so compare before copying.
