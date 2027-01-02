---
name: "P-space, Separable implies Locally connected"
kind: implication
hypotheses: [p-space, separable]
conclusion: locally-connected
status: lean
lean: TopologyByExample.SeparablePSpaceLocallyConnected.locallyConnectedSpace_of_pSpace_of_separable
---
## Statement

Every [separable](../properties/separable.md) [P-space](../properties/p-space.md) is [locally connected](../properties/locally-connected.md).

## Proof

A [separable space satisfies the countable chain condition](separable-implies-countable-chain-condition.md),
and every
[P-space satisfying the countable chain condition is locally connected](ccc-p-space-implies-locally-connected.md).
$\blacksquare$
