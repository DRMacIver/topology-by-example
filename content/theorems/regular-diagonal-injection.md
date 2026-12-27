---
name: 'Metric images give regular $G_\delta$-diagonals'
kind: general
concerns:
  properties: [submetrizable, gdelta-diagonal]
status: lean
lean: TopologyByExample.RegularDiagonals.of_submetrizable
---
## Statement

Every [submetrizable](../properties/submetrizable.md) space has
a [regular $G_\delta$-diagonal](regular-diagonal-compact.md).

## Proof

Take a continuous injection $f$ into a metric space with distance $d$.
The open neighbourhoods $d(f(x),f(y))<1/(n+1)$ of the diagonal have
closures contained in $d(f(x),f(y))\le 1/(n+1)$. Passing all
closed tests gives $f(x)=f(y)$ and hence $x=y$. $\blacksquare$
