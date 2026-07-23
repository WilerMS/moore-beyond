# Moore Beyond — contexto del proyecto

Canal de YouTube llevado por **Will** y **Eve**, pareja casada desde hace dos
años, residente en Madrid. El canal documenta en primera persona el proceso de
construir una familia: hijos, finanzas del hogar, vivienda y organización
doméstica.

- **Objetivo declarado en todos los vídeos y primer proceso documentado:**
  comprar su primera casa en Madrid. Cuando lleguen los hijos, se documentará
  también.
- **Público:** parejas jóvenes en España que están empezando ese mismo camino.
- **Propuesta:** cifras reales y decisiones reales, no consejos genéricos. Se
  muestra el proceso, no se teoriza sobre él.
- **Tono:** cercano, concreto, honesto con los errores. Nada de postureo
  financiero ni de consejos de inversión tajantes.

## Reparto de trabajo

| | Eve | Will |
|---|---|---|
| Hace | Ideas, investigación, guion | Grabación, edición, este repo |
| Herramientas | Navegador y móvil, Notion, Proyecto de Claude | DaVinci Resolve, Remotion, terminal |
| Git | **Nunca** | Sí |

Formato: el guion se graba **entero a una sola toma** con cámara y micro. Por
tanto el guion debe ser *hablable*, no leíble.

## Las tres reglas que no se rompen

1. **Notion es la fuente de verdad del ESTADO. El repo es la fuente de verdad
   de los ARTEFACTOS.** Nada se duplica entre ambos.
2. **Lo regenerable no se versiona.** Los renders salen deterministas de
   `overlays.json`; van a `.gitignore`.
3. **Un vídeo tiene un solo dueño según su columna de Notion.** Buzón y
   Guionizando → Eve. Grabando en adelante → Will. Nunca los dos sobre el mismo
   fichero, así no hay conflictos.

## Mapa del repo

| Carpeta | Qué vive aquí |
|---|---|
| `.claude/skills/` | Skills de Claude. Se empaquetan a `dist/` y se suben **a mano** a claude.ai. |
| `docs/` | Conocimiento estable del canal: marca, público, voz. |
| `docs/research/` | Un fichero por tema investigado, con fuentes y fechas. |
| `docs/journey/` | Registro cronológico del proceso real (hitos, cifras, decisiones). |
| `content/ideas.md` | Buzón de ideas en bruto, antes de existir en Notion. |
| `content/videos/NNN-slug/` | Todos los artefactos de un vídeo. |
| `content/videos/_plantilla/` | Plantilla que copia `nuevo-video.sh`. No tocar a mano por vídeo. |
| `scripts/` | Utilidades. Bash para el repo, `.mjs` (Node ESM) para Notion. |
| `dist/` | Zips de skills. Regenerable, ignorado por git salvo `.gitkeep`. |

Ficheros de cada vídeo:

- `video.json` — metadatos de control (ver esquema abajo).
- `brief.md` — para qué existe el vídeo: promesa, ángulo, qué se muestra.
- `script.md` — guion a dos columnas: **quién habla / qué se ve**.
- `shotlist.md` — planos, localizaciones, atrezzo, b-roll a capturar.
- `overlays.json` — contrato con la edición. Regenerado desde las marcas del guion.
- `metadata.md` — título, descripción, capítulos y tags de publicación.

## Convenciones

- Carpetas de vídeo: `NNN-slug-en-kebab-case`, empezando en `001`.
- IDs de overlay: `NNN_OO_tipo` (vídeo, orden, tipo). Ej.: `007_03_grafico`.
- Renders: `NNN_OO_tipo.mov`.
- **Todo en español**, incluidos nombres de fichero, ramas y mensajes de commit.
- Commits atómicos, en español, sin firma de coautoría.

## Marca

- Tipografía: **Plus Jakarta Sans**.
- Dorado `#C8973A`. Casi-negro `#1A1714`. Paleta neutra cálida alrededor.
- Composiciones a **4K/30 fps**, salvo el CTA de YouTube (**1080p**).

Detalle completo en `docs/brand.md`.

## Stack

Remotion (React) para overlays con canal alfa → DaVinci Resolve para montaje →
Photopea para imagen. Notion como board de estados.

## Estados de un vídeo

`buzon` → `guionizando` → `grabando` → `editando` → `revisando` → `subida` →
`terminado`

El slug en minúsculas es el que vive en `video.json`; en Notion la columna
`Estado` usa las etiquetas legibles (Buzón de ideas, Guionizando, …).

## Esquema de `video.json`

```json
{
  "id": "007",
  "slug": "cuanto-necesitas-para-la-entrada",
  "titulo_trabajo": "",
  "estado": "guionizando",
  "notion_page_id": "",
  "guion_hash": "",
  "assets_dir": "~/moore-beyond/media/007",
  "duracion_objetivo_seg": 720,
  "fecha_grabacion": null,
  "fecha_publicacion": null
}
```

`guion_hash` es el **sha1 de `script.md` en el momento de grabar**. Sirve para
detectar si el guion cambió después de la grabación — el fallo que provocaría
renderizar overlays con datos que ya no se dicen.

## Esquema de `overlays.json`

Contrato entre el guion y la edición. Cada marca inline del guion
(`{{dato: ...}}`, `{{grafico: ...}}`) se convierte en una entrada:

- `ancla` — la **frase exacta** del guion donde va el overlay. Es lo que permite
  colocarlo en el timecode correcto usando la transcripción por palabras de la
  toma única.
- `timecode` — `null` hasta que la edición lo resuelve desde el `ancla`.
- `tipo` — determina qué componente de Remotion lo renderiza.
- `props` — los datos que consume ese componente.

## Fases del proyecto

- **A — Andamiaje.** Hecha.
- **B — Skills** (`validar-idea`, `investigar-tema`, `escribir-guion`).
- **C — Puente con Notion** (`pull-video.mjs`, `push-estado.mjs`, `pull-todos.mjs`).
- **D — Edición.** No empezar hasta tener 4-5 vídeos publicados y saber qué
  overlays se repiten de verdad.

## Fuera de alcance — se hace a mano en claude.ai

Crear el Proyecto de Claude, subir los ficheros de conocimiento, subir los zips
de las skills y conectar el conector de Notion. **No hay API pública para ello
y la decisión tomada es hacerlo a mano.** No intentes automatizarlo.
