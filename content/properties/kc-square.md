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

## Motivation

The square of a [KC space](../theorems/kc-square-implies-kc.md) need not be a KC space, so this is a stronger condition. It is equivalent to being [$k_1$-Hausdorff](../theorems/k1-hausdorff-implies-kc-square.md), and it is implied by the [Hausdorff](../theorems/t2-implies-kc-square.md) axiom. The [one-point compactification of the rationals](../spaces/opc-rationals/index.md) is a KC space whose square is not one, and the [cocountable topology on the reals](../spaces/cocountable-reals/index.md) has a KC square but is not Hausdorff. For [compact](../theorems/compact-kc-square-implies-t2.md) spaces a KC square gives the Hausdorff axiom.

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
