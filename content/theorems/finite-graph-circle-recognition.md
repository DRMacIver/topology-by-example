---
name: Recognising the circle without assuming Hausdorff separation
kind: general
concerns: {properties: [nondegenerate, connected, locally-path-connected, has-cut-point, weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, abelian-fundamental-group, euler-characteristic-zero], spaces: [circle]}
status: lean
lean: TopologyByExample.GraphRecognition.circle_of_alternatives
---
## Statement

Let $X$ be a nondegenerate, connected, locally path connected space
without [cut points](../properties/has-cut-point.md). Suppose either that
$X$ is [weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or that it has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $X$ has [abelian fundamental group](../properties/abelian-fundamental-group.md)
or [vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
then $X$ is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

By [finite graph recognition](finite-graph-recognition.md), $X$ is Hausdorff.
It therefore [contains a circle](no-cut-point-contains-circle.md).
A proper circle would give a [second circle](proper-circle-incomparable-circle.md)
with a different image. This contradicts uniqueness of the circle image
both in the [abelian case](curve-commuting-circles.md) and in the
[case of vanishing Euler characteristic](curve-euler-unique-circle.md). $\blacksquare$
