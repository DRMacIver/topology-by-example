---
name: A common fixed point in non-T₀ collectionwise Hausdorff D-spaces with abelian homeomorphism group
kind: implication
hypotheses: [~t0, abelian-homeomorphism-group, van-douwen-d-space, collectionwise-hausdorff]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.homeomorphismFixedPoint_of_collectionwiseHausdorff
---
## Statement

Suppose that a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
fails [$T_0$](../properties/t0.md) and has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Then some closed point is fixed by every homeomorphism. In particular
the space has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Choose distinct topologically indistinguishable points $x,y$. Their
transposition preserves every open set, so it is a homeomorphism.
It commutes with every homeomorphism, hence its support $\{x,y\}$ is
invariant under all of them. So is the common closure of the two
singletons.

The D-space property supplies a closed point in every nonempty closed
set $C$. Assign $X$ to points of $C$ and $X\setminus C$ elsewhere. A
closed discrete kernel covering $C$ by the assigned neighbourhoods must
meet $C$, and each of its points is closed.

Two distinct closed points form a closed discrete pair and hence have
disjoint open neighbourhoods. The common closure contains at
most one such point, since every neighbourhood of any of its points
contains $x$. Its unique closed point is therefore fixed by every
homeomorphism. $\blacksquare$
