# Verificaciones pendientes

Afirmaciones que ya se han dicho en cámara o que están escritas en un guion sin
grabar, y que **no tienen fuente**. La skill `investigar-tema` trabaja desde
aquí.

Cada línea se resuelve moviéndola a su fichero de `docs/research/<tema>.md` con
fuente, enlace y fecha.

---

## Errata detectada — vídeo de coste de vida (publicado)

Comparando el guion escrito con la transcripción de lo grabado aparecen
**cifras distintas para la misma partida en el mismo vídeo**. Detectado el
2026-07-23.

| Partida | Rótulo del guion | Diálogo escrito | Dicho en cámara |
|---|---|---|---|
| Alquiler | `RENT: €768` | 750 € | 750 € |
| Suministros | `UTILITIES: ~€125` | 100-115 € | 100-120 € |
| Transporte | `TRANSPORT: €110` | 120 € de gasolina | 120 € |
| Abono adulto | — | 49,20 € | «43,60… 43,50, more or less» |
| Salud y extras | `HEALTH & EXTRAS: €158.49` | 150 + 50 + 14 = 214 € | 214 € |
| Móviles | — | 19,95 € | «20 euros» |
| Centro de Madrid | — | 1.100-1.400 € | 1.100-1.300 € |
| **TOTAL** | **`~€1,591`** | **1.536 €** | **1.536 €** |

**El problema de fondo:** la cifra titular del vídeo, 1.536 €, **no se puede
reproducir sumando las partidas del propio vídeo**. Sumando lo que se dice en
cámara salen ~1.549 €; sumando el guion escrito salen ~1.581 €; el rótulo dice
1.591 €. Ninguno da 1.536.

En un canal cuya promesa es *«we are opening the spreadsheets»*, esa es la
única cifra que un espectador con calculadora va a intentar comprobar.

**Además:** el rótulo de alquiler dice 768 € y la voz dice 750 €. El de salud
dice 158,49 € y las partidas suman 214 €. **Rótulo y voz se contradicen en
pantalla.**

> Esto es exactamente el fallo que la arquitectura del repo existe para
> impedir: `overlays.json` generado desde las marcas del guion, `ancla` atada a
> la frase que se dice, y `guion_hash` para detectar que el guion cambió
> después de grabar. Aquí los rótulos se escribieron a mano en paralelo al
> diálogo y se desincronizaron.

**Pendiente de decidir:** qué se hace con el vídeo ya publicado — comentario
fijado con la corrección, o recogerlo en un vídeo posterior. La opción de no
hacer nada existe, pero es la que más cuesta si alguien hace la suma.

---

## Datos sin fuente dichos en cámara

- **Abono de transporte de la Comunidad de Madrid para 26-64 años.** El guion
  dice 49,20 €; en cámara se dijo ~43,50 €. Es un dato público y verificable, y
  está mal en uno de los dos sitios.
- **Abono joven 15-25 a 10 €/mes** y **menores de 14 gratis.** Probablemente
  correcto, sin fuente citada.
- **Precios estándar de Jazztel y Movistar** (12 € por 25 GB, 20 € por 50 GB).
  Caducan rápido: llevan fecha o no se dicen.
- **Tarifas de DIGI** (1 Gb por 30 €, 500 Mb por 10-20 €). Igual.

## Datos sin fuente en el guion sin grabar (compra de la casa)

- **20 % de entrada + 10 % de impuestos y gastos.** El 10 % es un redondeo
  conservador. Para segunda mano en Madrid el ITP y los gastos reales no dan
  exactamente eso, y en Guadalajara (Azuqueca) es distinto.
- **ITP de la Comunidad de Madrid frente a Castilla-La Mancha.** Sin verificar.
  Es la base de una idea de vídeo entera.
- **«Most apartments with three bedrooms cost way over 280,000 €».** Hace falta
  fuente: Idealista, Colegio de Registradores o INE, con fecha.
- **Okupación: «tres años de proceso judicial» y «por ley hay que seguir
  pagando agua, luz y gas».** Circula mucho en prensa española, está a menudo
  exagerado y ha habido reformas procesales. **No se graba sin fuente y
  fecha.** Ver la nota de posicionamiento en `content/ideas.md`.
- **Aval ICO del 20 % para menores de 35: no vigente en 2026.** Confirmado por
  Will, sin enlace. Conviene tener la referencia oficial de cuándo dejó de
  estarlo.

## Regla que sale de todo esto

**Ninguna cifra que no sea nuestra entra en un guion sin fuente y fecha.** Y
las nuestras salen de `docs/journey/casa-madrid.md` o de Houseve, nunca de la
memoria ni de un rótulo escrito aparte.
