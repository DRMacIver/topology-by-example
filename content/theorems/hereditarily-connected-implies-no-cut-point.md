---
name: Hereditarily connected spaces have no cut point
kind: implication
hypotheses: [hereditarily-connected]
conclusion: ~has-cut-point
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.not_hasCutPoint
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md) space has no
[cut point](../properties/has-cut-point.md).

## Proof

Deleting any point leaves a connected subspace by hereditary connectedness. $\blacksquare$
