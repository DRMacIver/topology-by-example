---
name: "A CW structure from finite generation of homology in weak Hausdorff spaces of dimension at most one without cut points"
kind: implication
hypotheses: [nondegenerate, connected, locally-path-connected, weak-hausdorff, dim-at-most-one, finitely-generated-homology, ~has-cut-point]
conclusion: cw-complex
status: lean
lean: TopologyByExample.GraphRecognition.weak_homology_cw
---
## Statement

Let $X$ be [nondegenerate](../properties/nondegenerate.md),
[connected](../properties/connected.md) and
[locally path connected](../properties/locally-path-connected.md)
with no [cut point](../properties/has-cut-point.md).
Suppose $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md).

If $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then $X$ is a [CW-complex](../properties/cw-complex.md).

## Proof

By [finite graph recognition](finite-graph-recognition.md), $X$ is a finite
graph. Its vertices and open edges give the required cells. $\blacksquare$
