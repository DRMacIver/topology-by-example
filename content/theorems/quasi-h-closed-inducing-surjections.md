---
name: Quasi-H-closedness and inducing surjections
kind: general
concerns:
  properties: [quasi-h-closed]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.induced_iff
---
## Statement

Let $f:X\to Y$ be a surjection such that the open sets of $X$ are exactly the
inverse images of the open sets of $Y$. Then $X$ is [quasi-H-closed](../properties/quasi-h-closed.md)
if and only if $Y$ is quasi-H-closed.

## Proof

*From $X$ to $Y$.* The map $f$ is continuous, so the [continuous image theorem](quasi-h-closed-continuous-images.md) applies.

*From $Y$ to $X$.* Write each member of a given open cover as $f^{-1}(U)$ with $U$ open.
These $U$ cover $Y$ by surjectivity. Select finitely many whose closures cover $Y$.
For each $U$ one has $\overline{f^{-1}(U)}=f^{-1}(\overline U)$ since neighbourhoods
come from the target and nonempty intersections pull back to nonempty intersections.
The corresponding selected members therefore have closures covering $X$. $\blacksquare$
