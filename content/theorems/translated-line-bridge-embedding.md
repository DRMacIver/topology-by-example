---
name: 'An open self-embedding from a one-sided translation'
kind: general
concerns:
  properties: [fixed-point-property, rigid, locally-one-euclidean]
status: lean
lean: TopologyByExample.LineBridges.Pattern.move_open
---
## Statement

In the [translated construction](translated-line-bridge-periods.md),
suppose $t+S\subseteq S$. Translation by $t$ on the real line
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
