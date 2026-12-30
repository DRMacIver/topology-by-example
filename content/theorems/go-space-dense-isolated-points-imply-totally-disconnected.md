---
name: 'Dense isolated points in generalized ordered spaces'
kind: implication
hypotheses: [go-space, dense-isolated-points]
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.totallyDisconnected_of_denseIsolatedPoints
---
## Statement

A [generalized ordered space](../properties/go-space.md) with
[dense isolated points](../properties/dense-isolated-points.md) is
[totally disconnected](../properties/totally-disconnected.md).

## Proof

Every connected subset with two distinct points
[has nonempty interior](go-space-nowhere-locally-compact-imply-totally-disconnected.md).
Such a subset would contain an isolated point. Its singleton would be
both open and closed in the subset, contradicting connectedness.
$\blacksquare$
