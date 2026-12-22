---
name: Second countability of connected separable one-manifolds with boundary
kind: implication
hypotheses: [t2, connected, separable, locally-half-line]
conclusion: second-countable
status: lean
lean: TopologyByExample.OrderedRecognition.separableCharts
---
## Statement

Every [connected](../properties/connected.md),
[separable](../properties/separable.md), [Hausdorff](../properties/t2.md)
space with [half-line charts](../properties/locally-half-line.md)
is [second countable](../properties/second-countable.md).

## Proof

In the compact case a finite family of charts covers the space and we
can take the union of their countable bases. Otherwise the space is
[locally compact](locally-half-line-implies-locally-compact.md), hence
regular, and [locally orderable](locally-half-line-implies-locally-orderable.md).
It is therefore [linearly orderable](noncompact-connected-regular-locally-orderable-implies-linearly-orderable.md).
By separability and connectedness it
[embeds in the real line](connected-linearly-orderable-separable-implies-embeddable-in-real-line.md).
$\blacksquare$
