---
name: 'Finite-to-one continuous open surjections preserve Gδ spaces'
kind: general
concerns:
  properties: [gdelta-space]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.gdelta_space
---
## Statement

Let $f:X\to Y$ be a continuous open surjection with every fibre
$f^{-1}(y)$ finite. If $X$ is a
[$G_\delta$ space](../properties/gdelta-space.md), so is $Y$.

## Proof

For closed $F\subseteq Y$,
the inverse image $f^{-1}(F)$ is closed and therefore $G_\delta$.
The [image of this set](finite-to-one-open-gdelta-images.md)
is $G_\delta$, and surjectivity identifies it with $F$.
$\blacksquare$
