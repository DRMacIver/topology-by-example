---
name: "Compactness from finite generation of homology in spaces with unique sequential limits and countable dispersion without cut points"
kind: implication
hypotheses: [nondegenerate, connected, locally-path-connected, unique-sequential-limits, has-countable-dispersion-set, finitely-generated-homology, ~has-cut-point]
conclusion: compact
status: lean
lean: TopologyByExample.GraphRecognition.dispersion_homology_compact
---
## Statement

Let $X$ be [nondegenerate](../properties/nondegenerate.md),
[connected](../properties/connected.md) and
[locally path connected](../properties/locally-path-connected.md)
with no [cut point](../properties/has-cut-point.md).
Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then $X$ is [compact](../properties/compact.md).

## Proof

By [finite graph recognition](finite-graph-recognition.md), $X$ is a finite
graph. It is a finite union of compact edge images and vertices. $\blacksquare$
