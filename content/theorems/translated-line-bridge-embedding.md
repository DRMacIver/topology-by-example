---
name: 'A translation carrying offsets to offsets extends to an open embedding'
kind: general
concerns:
  properties: [fixed-point-property]
status: lean
lean: TopologyByExample.LineBridges.Pattern.move_open
---
## Statement

In a [line with translated rows of bridges](translated-line-bridge-periods.md)
with set of offsets $S$, suppose $t+S\subseteq S$. Translation by $t$ on the real line
and $b_{sn}\mapsto b_{t+s,n}$ on the bridges together define a
continuous open embedding of the space into itself.

## Proof

Translation is injective both on the line and on row labels.
At a real point it takes the usual neighbourhood basis onto a
neighbourhood basis at its image. At each bridge, the left and
right intervals of length $\epsilon$ next to its two marks go
to the corresponding intervals next to the translated marks.
Again it takes a neighbourhood basis onto a neighbourhood basis.
This proves continuity and openness. $\blacksquare$

If $t\ne 0$, this map moves every real point and carries every bridge
to a different row. So the space does not have the
[fixed point property](../properties/fixed-point-property.md).
