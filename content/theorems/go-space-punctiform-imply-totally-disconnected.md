---
name: "Punctiform generalized ordered spaces are totally disconnected"
kind: implication
hypotheses: [go-space, punctiform]
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.PunctiformSpace.totallyDisconnected
---
## Statement

Every [punctiform](../properties/punctiform.md)
[generalized ordered space](../properties/go-space.md) is
[totally disconnected](../properties/totally-disconnected.md).

## Proof

Take any connected subspace. It is itself a generalized ordered
space and therefore [linearly orderable](go-space-connected-implies-linearly-orderable.md)
by connectedness. This makes it Hausdorff and
[locally compact](connected-linearly-orderable-implies-locally-compact.md).
It remains punctiform as a subspace. Hence it is
[totally disconnected](locally-compact-t2-punctiform-implies-totally-disconnected.md)
and has at most one point. $\blacksquare$
