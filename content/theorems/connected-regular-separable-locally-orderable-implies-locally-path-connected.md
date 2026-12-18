---
name: Local path connectedness in separable locally orderable spaces
kind: implication
hypotheses: [locally-orderable, regular, connected, separable]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.OrderedRecognition.separableLocalPath
---
## Statement

A [connected](../properties/connected.md),
[regular](../properties/regular.md),
[separable](../properties/separable.md),
[locally orderable](../properties/locally-orderable.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

By [local connectedness](locally-orderable-regular-connected-implies-locally-connected.md)
we may take arbitrarily small connected open neighbourhoods inside
ordered charts. Each is separable because it is open, and linearly
orderable because it is convex in the chart. It therefore
[embeds in the real line](connected-linearly-orderable-separable-implies-embeddable-in-real-line.md)
as an interval and so is path connected. $\blacksquare$
