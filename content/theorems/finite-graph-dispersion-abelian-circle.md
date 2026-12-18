---
name: "Circle recognition from an abelian fundamental group in spaces with unique sequential limits and countable dispersion without cut points"
kind: characterisation
hypotheses: [nondegenerate, connected, locally-path-connected, unique-sequential-limits, has-countable-dispersion-set, abelian-fundamental-group, ~has-cut-point]
spaces: [circle]
status: lean
lean: TopologyByExample.GraphRecognition.dispersion_abelian_circle
---
## Statement

Let $X$ be [nondegenerate](../properties/nondegenerate.md),
[connected](../properties/connected.md) and
[locally path connected](../properties/locally-path-connected.md)
with no [cut point](../properties/has-cut-point.md).
Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $X$ has [abelian fundamental group](../properties/abelian-fundamental-group.md),
then $X$ is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

This is the case of an abelian fundamental group in
[circle recognition without Hausdorff separation](finite-graph-circle-recognition.md). $\blacksquare$
