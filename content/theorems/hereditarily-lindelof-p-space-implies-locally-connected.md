---
name: "Hereditarily Lindel\u00f6f, P-space implies Locally connected"
kind: implication
hypotheses: [hereditarily-lindelof, p-space]
conclusion: locally-connected
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_hereditarilyLindelof_pSpace
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) [P-space](../properties/p-space.md) is [locally connected](../properties/locally-connected.md).

## Proof

A [hereditarily Lindelöf space satisfies the countable chain condition](hereditarily-lindelof-implies-countable-chain-condition.md),
and every
[P-space satisfying the countable chain condition is locally connected](ccc-p-space-implies-locally-connected.md).
$\blacksquare$
