# Marca — Moore Beyond

## Domestic Glass

Fichero de conocimiento del Proyecto de Claude. Todo lo visual sale de aquí:
overlays de Remotion, miniaturas, cabeceras y CTA.

> **Todo el texto en pantalla va en inglés.** Y toda cifra de dinero se muestra
> en **euros y dólares**, sin excepción — el público es estadounidense. Los
> componentes de Remotion que muestren dinero aceptan las dos divisas de
> origen, no una traducida a mano.

**Lo que transmite:** confianza, cercanía, hogar, orden, seguridad, crecimiento.
Aspiracional, inteligente, tranquilo, minimalista.

## Dirección visual

**Es:** Warm Minimalism · Cozy Modern · Soft Editorial · Domestic Luxury ·
Calm Finance · Premium UI · Glassmorphism sutil.

**Principios:**

- Calma antes que espectáculo. Claridad antes que complejidad.
- Calidez antes que tecnología. El espacio es lo que da lujo.
- El movimiento respira. Todo debe sentirse suave.
- **Los overlays se integran en la escena, no se pegan encima.**
- Nada corporativo ni agresivo.

**No es, nunca:** neones · saturación alta · estética gaming · estética cripto ·
dashboards corporativos · animaciones bruscas · exceso de overlays · contrastes
agresivos · sombras duras · glassmorphism futurista exagerado.

## Tipografía

**Plus Jakarta Sans** en todo. Moderna, redondeada, suave, premium, y muy buena
con números — que es la mitad de lo que hace este canal.

| Uso | Peso |
|---|---|
| Titulares | Bold / ExtraBold |
| Subtítulos | Semibold |
| Cuerpo | Medium |
| **Cifras** | **Semibold** |

<!-- PENDIENTE: tamaños de referencia a 4K para titular, subtítulo, cifra y pie.
Sin esto los componentes de Remotion no se pueden tipar con constantes. -->

## Color

**Es una paleta clara sobre fondo cálido, no oscura.**

| Uso | Nombre | Hex |
|---|---|---|
| Fondo primario | Warm White | `#F7F4EF` |
| Fondo secundario | | `#EFE7DC` |
| Superficie elevada | | `#FFFFFF` al 85 % (`#FFFFFFD9`) |
| Bordes | | `#FFFFFF` al 35 % (`#FFFFFF59`) |
| Texto primario | | `#433B35` |
| Texto secundario | | `#6E6258` |

### Colores funcionales de finanzas

| Significado | Nombre | Hex |
|---|---|---|
| Positivo, ahorro | Sage Green | `#7A9B84` |
| Gastos | Muted Terracotta | `#C98B7A` |
| Inversiones | Dusty Blue | `#7C92A6` |
| Objetivos | Warm Gold | `#C7A86D` |
| Neutro | Warm Gray | `#8D8A86` |

Resuelto: en un gráfico de dinero, positivo es **Sage Green** y negativo es
**Muted Terracotta**. Nada de verde-de-bolsa ni de rojo de alarma.

> **Derogado.** El documento de bootstrap del repo fijaba un dorado `#C8973A` y
> un casi-negro `#1A1714`. **Esos dos valores no son de la marca**: los
> inventó Claude en la web al redactar el bootstrap, sin que nadie los pidiera.
> No se usan. **Domestic Glass es la única fuente de verdad visual.**
>
> Nota para futuras sesiones: si un dato visual solo aparece en el documento de
> bootstrap y no en este fichero, **desconfía y pregunta** antes de usarlo.

## Glassmorphism

**Soft Domestic Glass.** Blur muy sutil, transparencia ligera, sombras suaves,
bordes finos. **90 % mate, 10 % glossy.**

| Parámetro | Valor |
|---|---|
| Opacidad del panel | 85 %–92 % |
| Blur | 10–20 px |
| Borde | 1 px, blanco al 15 %–25 % |
| Radio | 24–30 px |
| Sombras | Muy suaves, difusas, baja opacidad |

> **Aviso técnico para la fase D.** El blur de cristal (`backdrop-filter`) **no
> funciona en un render con canal alfa**: no hay nada detrás que desenfocar,
> porque el vídeo no está dentro de la composición de Remotion. Hay tres
> salidas y conviene decidirla antes de construir componentes:
>
> 1. **Falsear el cristal** — tarjeta blanca semitransparente sin blur real.
>    Lo más simple; a 85-92 % de opacidad casi no se nota la diferencia.
> 2. **Hacer el blur en Resolve** — exportar el overlay con alfa, duplicar la
>    toma, aplicarle un desenfoque y enmascararlo con el alfa del overlay. Es
>    la práctica estándar y da el cristal de verdad.
> 3. **Meter la toma dentro de Remotion** — cristal real, pero se pierde el
>    flujo de overlays independientes.
>
> Recomendación: **la 2**. La 1 como plan rápido si un vídeo va con prisa.

## Movimiento

Cinemático, suave, fluido, calmado.

| Parámetro | Valor |
|---|---|
| Tipos | Fade in/out, translate Y leve, escala leve, blur reveal suave |
| Duración | 600–900 ms |
| Easing | `easeOutCubic`, `easeInOutCubic` |

**Nunca:** bounce, overshoot, zooms agresivos, slides rápidos, cortes bruscos.

Consecuencia práctica: con 700 ms de entrada y 700 ms de salida, **ningún
overlay debe durar menos de ~2,5 s** o se ve entrar y salir sin llegar a
leerse.

## Catálogo de componentes

Estos son los `tipo` de `overlays.json`. Mapeo inicial del sistema de diseño a
la nomenclatura del repo — provisional hasta que la fase D confirme cuáles se
repiten de verdad.

| `tipo` | Componente | Para qué |
|---|---|---|
| `dato` | Financial Stat Card | Una cifra destacada. Es la marca `{{dato:}}` |
| `grafico` | Charts | Es la marca `{{grafico:}}` |
| `rotulo` | Lower Third | Nombre, rol, contexto |
| `tarjeta` | Glass Card | Contenedor genérico de texto |
| `tabla` | Tables | Desgloses de partidas |
| `linea` | Timelines | El progreso del ahorro, hitos del proceso |
| `comparativa` | Comparison Layouts | Madrid contra el corredor, España contra EE. UU. |
| `etiqueta` | Ambient Labels / Tags | Apuntes flotantes, ligeros |
| `nota` | Callouts | Aviso o matiz sobre lo que se está diciendo |
| `ui` | Floating UI / App Mockups / Dashboard Scenes | Houseve, Idealista, el banco |

**Solo dos marcas se escriben en el guion:** `{{dato:}}` y `{{grafico:}}`. Son
las que Eve necesita desde el móvil. Los demás tipos los añade Will al montar
`overlays.json`. Si el guion tuviera diez marcas distintas, nadie las usaría.

### Estilo de gráficos

Líneas redondeadas, grids suaves, colores cálidos de la paleta funcional,
animaciones lentas. Tipos: línea, barras, donut, tarta, indicadores de
progreso, crecimiento.

## Formatos de composición

| Pieza | Resolución | FPS |
|---|---|---|
| Overlays de vídeo | 3840 × 2160 (4K) | 30 |
| CTA de YouTube | 1920 × 1080 | 30 |

Render con **canal alfa** (ProRes 4444) para componer sobre la toma en Resolve.

<!-- PENDIENTE: márgenes seguros (title safe) en px a 4K. -->

## Miniaturas

Calmadas, premium, limpias, aspiracionales, emocionales, minimalistas.

**Sí:** buena iluminación · composición limpia · **texto mínimo** ·
storytelling visual · color grading cálido.

**No:** flechas · saturación extrema · caras exageradas · clickbait agresivo ·
exceso de texto.

<!-- PENDIENTE: ¿salís los dos en la miniatura, uno, o ninguno? ¿Cuántas
palabras como máximo? Se decide con 3-4 publicadas y datos de CTR. -->

## Contenido en pantalla

**Principal:** la pareja en cámara. Lifestyle financiero, finanzas del hogar,
crecimiento personal y económico.

**Secundario:** b-roll, paisajes, edificios, apps, capturas, diagramas,
gráficos, UI a pantalla completa.

## Logo

<!-- PENDIENTE: ¿existe logotipo? Fichero, versiones y tamaño mínimo. Si no
existe, decidir si el canal es solo tipográfico. -->

## Lo que NO hacemos

- Nada de estética de finanzas de gurú: ni verdes de bolsa, ni flechas
  chillonas, ni fajos de billetes.
- Nada de tipografías condensadas de clickbait.
- Las cifras se muestran tal cual son, sin redondear al alza para que luzcan.

## Dónde vive esto fuera del repo

**Figma:** `Moore Beyond — Domestic Glass`. Páginas: *Foundations* (colores,
tipografía, radius, sombras, blur, tokens), *Components* (cards, charts, lower
thirds, timelines, overlays, UI), *Exploration* (ideas, gradientes,
miniaturas, motion).

**Método:** diseñar rápido, iterar constantemente, no buscar la perfección
inicial, componentes reutilizables, pensar en edición rápida, **coherencia
visual absoluta**.

**DaVinci Resolve** — estructura de carpetas del proyecto:

```
Assets · Fonts · Music · SFX · Overlays · Charts · Lower Thirds
Thumbnails · LUTs · Projects · Exports

Overlays/
  Glass Cards · Labels · UI · Finance · Timelines
```
