# Marca — Moore Beyond

Fichero de conocimiento del Proyecto de Claude. Todo lo visual del canal sale
de aquí: overlays de Remotion, miniaturas, cabeceras y CTA.

> **Todo el texto en pantalla va en inglés.** Y toda cifra de dinero se muestra
> en **euros y dólares**, sin excepción — el público es estadounidense. Los
> componentes de Remotion que muestren dinero tienen que aceptar las dos
> divisas de origen, no una traducida a mano.

## Tipografía

**Plus Jakarta Sans** en todo.

<!-- PENDIENTE: pesos exactos que usamos (¿ExtraBold para titulares, Medium para
cuerpo?) y tamaños de referencia a 4K para titular / subtítulo / cifra / pie. -->

## Color

| Uso | Nombre | Hex |
|---|---|---|
| Acento, cifras destacadas, subrayados | Dorado | `#C8973A` |
| Fondo oscuro, texto sobre claro | Casi-negro | `#1A1714` |

Alrededor, **paleta neutra cálida** (cremas, arenas, marrones desaturados).

<!-- PENDIENTE: hex exactos de la paleta neutra cálida (crema de fondo, gris
cálido de texto secundario, línea/borde). Sin esto los overlays de Remotion no
se pueden tipar con constantes. -->

<!-- PENDIENTE: ¿hay color semántico para positivo/negativo en gráficos de
dinero? Si no, se decide al construir la FASE D. -->

## Formatos de composición

| Pieza | Resolución | FPS |
|---|---|---|
| Overlays de vídeo | 3840 × 2160 (4K) | 30 |
| CTA de YouTube | 1920 × 1080 | 30 |

Los overlays se renderizan con **canal alfa** (ProRes 4444) para componer sobre
la toma en DaVinci Resolve.

<!-- PENDIENTE: márgenes seguros (title safe) que respetamos, en px a 4K. -->

## Logo e identidad

<!-- PENDIENTE: ¿existe logotipo? Fichero, versiones (claro/oscuro), y tamaño
mínimo. Si aún no existe, decidir si el canal usa solo tipografía. -->

## Miniaturas

<!-- PENDIENTE: reglas de miniatura una vez tengamos 3-4 publicadas y sepamos
qué funciona: cuántas palabras máximo, si salimos los dos o uno, encuadre,
dónde va el dorado. -->

## Lo que NO hacemos

- Nada de estética de "finanzas de gurú": ni verdes de bolsa, ni flechas
  chillonas, ni fajos de billetes.
- Nada de tipografías condensadas de clickbait.
- Las cifras se muestran tal cual son, sin redondear al alza para que luzcan.
