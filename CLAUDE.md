# Moore Beyond — contexto del proyecto

Canal de YouTube: <https://www.youtube.com/@MooreBeyond>

**Eve** (Eve Janise Gamboa, 29) y **Will** (Wiler Mariñez, 28). Pareja casada,
más de 10 años juntos, 2 casados. Eve es de Guatemala; Will, de República
Dominicana. Se conocieron en España a los 17, crecieron en el País Vasco y hoy
tienen **nacionalidad española** (aún no dicho en el canal). Viven de alquiler
fuera de Madrid capital. Eve es teleoperadora de asistencia telefónica de
emergencias del sector del automóvil; Will es desarrollador de software con 5
años de experiencia y sigue estudiando la carrera.

## Idioma — la regla que más se olvida

**Idioma de trabajo: español. Idioma del producto: inglés.**

| En español | En inglés |
|---|---|
| `CLAUDE.md`, `docs/`, commits, nombres de fichero | Diálogo de los guiones |
| Nombres de bloque y notas de b-roll | Títulos, descripciones, tags, miniaturas |
| Las conversaciones con las skills | Todo lo que ve el espectador |

Las skills conversan en español y **entregan en inglés**.

## El canal

Público angloparlante, sobre todo estadounidense. Tres círculos por orden:
gente que se plantea mudarse a Europa, público afroamericano del movimiento
**Blaxit**, y curiosos de Europa.

**Dos objetivos que aún no se han fusionado:** «España explicada a un
americano» (trae visitas) y «una pareja negra construyendo su familia y su casa
en Europa» (trae comunidad). **La compra de la casa cose los dos** y es el foco
declarado. Cuando hay que elegir, se publican los dos: primero el de visitas.

**Toda cifra de dinero va en euros y en dólares.** Sin excepción.

Detalle completo en `docs/audience.md`.

## El proceso documentado

Comprar la primera casa. Objetivo **180.000 €**, búsqueda desde 160.000, segunda
mano, en Madrid capital y corredor (Alcalá, Torrejón, Alcobendas, San Sebastián
de los Reyes, Azuqueca — que es Guadalajara, no Madrid). Sin ayuda familiar y
sin deudas: **ese es el activo del canal.**

Cifras vivas y su histórico en `docs/journey/casa-madrid.md`. **Ninguna cifra
se dice de memoria: sale de ahí o de `docs/research/`.**

## Reparto de trabajo

| | Eve | Will |
|---|---|---|
| Hace | Ideas, investigación, guion | Grabación, edición, este repo |
| Herramientas | Navegador y móvil, Notion, Proyecto de Claude | DaVinci Resolve, Remotion, terminal |
| Git | **Nunca** | Sí |

El guion se graba **entero a una sola toma**, los dos en el sofá. Por tanto el
guion debe ser *hablable*, no leíble — y **no puede llenar cada segundo**: se
interrumpen, y eso es lo mejor de los vídeos. Ver `docs/voz.md`.

Duración objetivo: **480 s (8 min)**. El vídeo publicado dura 6:53.

## Las tres reglas que no se rompen

1. **Notion es la fuente de verdad del ESTADO. El repo es la fuente de verdad
   de los ARTEFACTOS.** Nada se duplica entre ambos.
2. **Lo regenerable no se versiona.** Los renders salen deterministas de
   `overlays.json`; van a `.gitignore`.
3. **Un vídeo tiene un solo dueño según su columna de Notion.** Buzón y
   Guionizando → Eve. Grabando en adelante → Will.

## Mapa del repo

| Carpeta | Qué vive aquí |
|---|---|
| `.claude/skills/` | Skills. Se empaquetan a `dist/` y se suben **a mano** a claude.ai. |
| `docs/` | Conocimiento estable: marca, público, voz. |
| `docs/transcripciones/` | Transcripciones literales de lo publicado. Materia prima de `voz.md`. No se editan. |
| `docs/research/` | Un fichero por tema investigado, con fuente y fecha. |
| `docs/journey/` | El proceso real de la casa: hitos, cifras, decisiones. |
| `content/ideas.md` | Buzón de ideas antes de existir en Notion. |
| `content/videos/NNN-slug/` | Artefactos de un vídeo. |
| `content/videos/_plantilla/` | Plantilla que copia `nuevo-video.sh`. |
| `scripts/` | Bash para el repo, `.mjs` (Node ESM) para Notion. |
| `dist/` | Zips de skills. Regenerable, ignorado. |

Ficheros de cada vídeo: `video.json` (control), `brief.md` (para qué existe),
`script.md` (guion), `shotlist.md` (planos), `overlays.json` (contrato con la
edición), `metadata.md` (publicación).

## Convenciones

- Carpetas de vídeo: `NNN-slug-en-kebab-case`, desde `001`.
- IDs de overlay: `NNN_OO_tipo`. Renders: `NNN_OO_tipo.mov`.
- Commits atómicos, en español, sin firma de coautoría.

## Marca — «Domestic Glass»

Plus Jakarta Sans. **Paleta clara y cálida**, no oscura: fondo Warm White
`#F7F4EF`, texto `#433B35`, y colores funcionales de finanzas (positivo Sage
Green `#7A9B84`, gastos Muted Terracotta `#C98B7A`, objetivos Warm Gold
`#C7A86D`). Glassmorphism sutil, movimiento de 600-900 ms con easing suave.
Calma antes que espectáculo; **los overlays se integran en la escena, no se
pegan encima**. 4K/30 fps salvo el CTA de YouTube (1080p). Canal alfa (ProRes
4444).

Sistema completo, catálogo de componentes y aviso técnico sobre el blur con
alfa: `docs/brand.md`.

## Stack

Remotion (React) → DaVinci Resolve → Photopea. Notion como board de estados.
**Houseve**, app propia de la pareja, es donde llevan gastos y ahorro: es la
fuente real de las cifras del canal. Hay conector MCP disponible en la sesión;
**no se usa sin permiso explícito.**

## Estados

`buzon` → `guionizando` → `grabando` → `editando` → `revisando` → `subida` →
`terminado`. Minúsculas en `video.json`; etiquetas legibles en la columna
`Estado` de Notion.

## `video.json`

Campos: `id`, `slug`, `titulo_trabajo`, `estado`, `notion_page_id`,
`guion_hash`, `assets_dir`, `duracion_objetivo_seg`, `fecha_grabacion`,
`fecha_publicacion`. Esquema vivo en `content/videos/_plantilla/video.json`.

`guion_hash` es el **sha1 de `script.md` al grabar**. Detecta si el guion
cambió después — el fallo que renderizaría overlays con datos que ya no se
dicen.

## `overlays.json`

Contrato entre guion y edición. Cada marca inline (`{{dato: ...}}`,
`{{grafico: ...}}`) es una entrada. `ancla` guarda la **frase exacta** del
guion, que permite colocar el overlay en el timecode correcto con la
transcripción por palabras de la toma única. `timecode` es `null` hasta que la
edición lo resuelve.

## Fases

- **A — Andamiaje.** Hecha.
- **B — Skills** (`validar-idea`, `investigar-tema`, `escribir-guion`).
- **C — Puente con Notion** (`pull-video.mjs`, `push-estado.mjs`, `pull-todos.mjs`).
- **D — Edición.** No empezar hasta 4-5 vídeos publicados.

## Fuera de alcance — a mano en claude.ai

Crear el Proyecto de Claude, subir los ficheros de conocimiento, subir los zips
de las skills y conectar el conector de Notion. **No hay API pública y la
decisión es hacerlo a mano.** No intentes automatizarlo.
