---
name: A two-point kernel in dimension at most one
kind: implication
hypotheses: [artinian, has-generic-point, dim-at-most-one, ~collectionwise-hausdorff]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.HasGenericPoint.kernel
---
## Statement

An [Artinian](../properties/artinian.md) space with a
[generic point](../properties/has-generic-point.md) and
[dimension at most one](../properties/dim-at-most-one.md) is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
if it fails to be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Some closed discrete set must have at least two points, say $p$ and
$q$, since smaller sets admit disjoint open expansions. Both points
are closed. Let $U$ and $V$ be their least open neighbourhoods,
which exist by the [Alexandrov property](artinian-implies-alexandrov.md).

Shrink the open cover $U,V,X\setminus\{p,q\}$ to an open cover of
multiplicity at most two. The first two sets must still contain
$p$ and $q$ respectively, so neither can shrink. The third must
become empty, since every nonempty open set contains the generic
point. Thus $U\cup V=X$, and the closed discrete pair $\{p,q\}$
works for every neighbourhood assignment. $\blacksquare$
