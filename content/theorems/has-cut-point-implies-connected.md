---
name: Spaces with a cut point are connected
kind: implication
hypotheses: [has-cut-point]
conclusion: connected
status: lean
lean: TopologyByExample.HasCutPoint.toPreconnectedSpace
---
## Statement

Every space with a [cut point](../properties/has-cut-point.md) is [connected](../properties/connected.md).

## Proof

Connectedness of the whole space is part of the definition of a cut point. $\blacksquare$
