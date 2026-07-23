# <!-- PENDIENTE: título de trabajo en inglés -->

> **Se graba entero a una sola toma y con teleprompter.** Este fichero **es**
> el texto del teleprompter: todo lo que hay aquí pasa por delante de los ojos
> al grabar. Escrito para decirse, no para leerse.
> Reglas completas en `docs/voz.md`.
>
> **Nombres de bloque y notas de b-roll en español. Todo el diálogo en inglés.**

**Marcas** — son el contrato con la edición. Van en **su propia línea, justo
debajo** de la frase a la que se refieren. **Nunca dentro de una frase
hablada**: en el teleprompter aparecerían en mitad de lo que hay que leer.

```
[WILL]: We currently pay 750 euros a month.
{{dato: €750 / $810 · our rent}}
```

Solo hay dos marcas: `{{dato: ...}}` y `{{grafico: ...}}`. De ahí sale
`overlays.json`, y el `ancla` es **la línea de diálogo inmediatamente
anterior**. Los demás tipos de overlay los añade Will al montar el JSON.

**Huecos de improvisación.** `[HUECO: ...]` en su propia línea marca dónde uno
de los dos deja de leer y entra a romper. **Se escribe qué se espera, no el
remate** — el remate no sobrevive al papel. Ver `docs/voz.md`.

---

## BLOQUE 1: El gancho

_Primeros 15 segundos. Mito contra realidad, o el patrón de dos tiempos:
Eve dice el sueño y el miedo, Will se gira a cámara y le dice al espectador
por qué le concierne._

[EVE]:

[WILL]:

## BLOQUE 2: La promesa

_Qué se abre hoy. «Today we are opening our spreadsheets…»_

[Visual/B-roll: ]

[WILL]:

## BLOQUE 3: <!-- PENDIENTE: nombre del bloque -->

_Transición hablada, no rótulo: «Next up…», «And then there's…», «Okay, now
let's talk about…»_

[Visual/B-roll: ]

[EVE]:

[WILL]:

[HUECO: ]

## BLOQUE 4: <!-- PENDIENTE: nombre del bloque -->

[Visual/B-roll: ]

[EVE]:

[WILL]:

## BLOQUE 5: The moment of truth

_La cifra total. Siempre en euros y en dólares. La dice Eve._

[Visual/B-roll: ]

[EVE]: Alright, the moment of truth.
{{dato: }}

## BLOQUE 6: Is it worth it?

_Respuesta honesta y conexión con el objetivo de la casa. Siempre se conecta._

[EVE]:

[WILL]:

## BLOQUE 7: Despedida y CTA

_Pregunta real al público, no «comenta abajo». Una que de verdad queramos que
nos contesten._

[Visual/B-roll: Plano medio de los dos en el sofá, cercano]

[EVE]:

[WILL]:

[WILL & EVE]: Thanks for hanging out with us. We'll see you in the next one.

---

## Checklist antes de dar el guion por bueno

- ☐ Todas las cifras en **euros y dólares**
- ☐ **Cada `{{dato:}}` dice exactamente la misma cifra que la voz.** Nunca se
  escribe un rótulo aparte del diálogo: se desincronizan. Ver
  `docs/research/verificaciones-pendientes.md`
- ☐ **El total suma.** Si el vídeo da una cifra final, sale de sumar las
  partidas que se han dicho en cámara, no de otro sitio
- ☐ Cada cifra propia tiene su **número del espectador** (ver `docs/voz.md`)
- ☐ Nada de jerga española sin explicar en la frase siguiente
- ☐ Leído en alto entero, cronometrado. Objetivo ~8 min, escrito un 10-15 % largo
- ☐ **Ninguna frase de Will pasa de ~18 palabras**, ni su turno de ~35
- ☐ Ninguna marca `{{...}}` queda dentro de una frase hablada
- ☐ Al menos un `[HUECO: ]` por vídeo
- ☐ Los datos que no son nuestros tienen fuente en `docs/research/`
