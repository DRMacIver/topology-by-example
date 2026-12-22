---
name: "Compactness from finite generation of homology in weak Hausdorff spaces of dimension at most one without cut points"
kind: implication
hypotheses: [nondegenerate, connected, locally-path-connected, weak-hausdorff, dim-at-most-one, finitely-generated-homology, ~has-cut-point]
conclusion: compact
status: lean
lean: TopologyByExample.GraphRecognition.weak_homology_compact
---
## Statement

Let $X$ be [nondegenerate](../properties/nondegenerate.md),
[connected](../properties/connected.md) and
[locally path connected](../properties/locally-path-connected.md)
with no [cut point](../properties/has-cut-point.md).
Suppose $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md).

If $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then $X$ is [compact](../properties/compact.md).

## Proof

By [finite graph recognition](finite-graph-recognition.md), $X$ is a finite
graph. It is a finite union of compact edge images and vertices. $\blacksquare$
