---
name: KC square
aliases: []
lean: TopologyByExample.KCSquare X
lean_invariant: TopologyByExample.Homeomorph.kcSquare_iff
forms:
  noun: a KC square
  predicate: has a KC square
  negation: does not have a KC square
  plural: have KC squares
  plural_negation: do not have KC squares
---
## Definition

A space $X$ **has a KC square** if every compact subset of $X \times X$
is closed in the product topology.

## Characterisation

Equivalently, every compact subspace of $X$ is closed and Hausdorff.

*From the square to compact subspaces.* If the square is [KC](kc-space.md) and $K$ is compact in $X$,
the image of $K$ under the diagonal map is compact and therefore closed.
Its inverse image under the same map is $K$, so $K$ is closed.
Restricting that closed diagonal image to $K \times K$ shows that $K$
is Hausdorff.

*From compact subspaces to all powers.* Suppose every compact subspace of $X$ is closed and Hausdorff.
In any power of $X$, each coordinate projection of a compact set $C$ is
compact, hence closed and Hausdorff. The product of these projections is
a closed Hausdorff subspace containing $C$. Thus $C$ is closed in that
subspace and therefore in the whole power. In particular, the square is KC. $\blacksquare$
