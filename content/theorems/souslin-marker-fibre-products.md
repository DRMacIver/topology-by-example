---
name: Products of different colour fibres in the Souslin tree construction
kind: general
concerns: {properties: [lindelof, lindelof-square, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.not_lindelof_fibres
---
## Statement

In the [Souslin tree construction with marker
tails](souslin-colours-realization.md), the product of the fibres
of two distinct colours $u,v$ is not Lindelöf.

## Proof

Let $q$ be the colour map and $b_x$ the binary code of $x$.
For each $\xi<\omega_1$ take the open set of pairs $(x,y)$
with $b_x(\xi)\ne b_y(\xi)$. These sets cover
$q^{-1}(u)\times q^{-1}(v)$ since the codes are injective.

Given countably many indices, choose a node whose height exceeds
all of them. Take extensions of colours $u$ and $v$. Their codes
agree at all the chosen indices because the corresponding letters
are inherited from the common predecessor. $\blacksquare$
