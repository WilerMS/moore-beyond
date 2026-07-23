# Moore Beyond

Repositorio de producción del canal de YouTube **Moore Beyond**.

Documentamos en primera persona el proceso de construir una familia en Madrid:
la compra de nuestra primera casa, las finanzas del hogar, la organización
doméstica. Cifras reales y decisiones reales.

Aquí viven los **artefactos**: guiones, briefs, shotlists, investigación y la
configuración de las herramientas. El **estado** de cada vídeo vive en Notion.

> Contexto completo para sesiones de Claude Code: [`CLAUDE.md`](CLAUDE.md).

## Quién toca qué

- **Eve** — ideas, investigación y guion. Trabaja desde navegador y móvil, en
  Notion y en el Proyecto de Claude. No necesita git ni terminal.
- **Will** — grabación, edición en DaVinci Resolve, Remotion y este repo.

Un vídeo tiene un solo dueño según su columna de Notion: Buzón y Guionizando →
Eve; Grabando en adelante → Will.

## Puesta en marcha

```bash
git clone https://github.com/WilerMS/moore-beyond.git
cd moore-beyond
cp .env.example .env   # rellenar cuando exista la FASE C
```

## Uso

### Crear un vídeo nuevo

```bash
./scripts/nuevo-video.sh cuanto-necesitas-para-la-entrada
```

Calcula el siguiente número correlativo, copia la plantilla y deja la carpeta
lista en `content/videos/NNN-slug/`.

### Empaquetar las skills

```bash
./scripts/build-skills.sh                  # genera dist/*.zip y reporta estado
./scripts/build-skills.sh --marcar-subido  # tras subirlas a mano a claude.ai
```

_(FASE B — todavía no implementado.)_

### Sincronizar con Notion

```bash
node scripts/pull-video.mjs 007
node scripts/push-estado.mjs 007 grabando
node scripts/pull-todos.mjs
```

_(FASE C — todavía no implementado.)_

## Estructura

```
docs/       conocimiento estable del canal (marca, público, voz, research, journey)
content/    ideas y carpetas de vídeo
scripts/    utilidades de repo y puente con Notion
.claude/    skills de Claude
dist/       zips generados (ignorado por git)
```

## Convenciones

- Carpetas de vídeo: `NNN-slug-en-kebab-case`.
- IDs de overlay: `NNN_OO_tipo`. Renders: `NNN_OO_tipo.mov`.
- Todo en español, incluidos nombres de fichero y commits.
- Lo regenerable (renders, zips, media) no se versiona.

## Lo que NO está automatizado

Crear el Proyecto de Claude, subir los ficheros de conocimiento, subir los zips
de las skills y conectar el conector de Notion se hacen **a mano** en
claude.ai. No hay API pública para ello.
