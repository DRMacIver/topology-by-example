---
name: 'Finite-to-one continuous open images of Gδ spaces'
kind: general
concerns:
  properties: [gdelta-space]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.gdelta_space
---
## Statement

A finite-to-one continuous open image of a
[$G_\delta$ space](../properties/gdelta-space.md) is a
$G_\delta$ space.

## Proof

Let $f:X\to Y$ be the surjection. For closed $F\subseteq Y$,
the inverse image $f^{-1}(F)$ is closed and therefore $G_\delta$.
The [image of this set](finite-to-one-open-gdelta-images.md)
is $G_\delta$, and surjectivity identifies it with $F$.
$\blacksquare$
