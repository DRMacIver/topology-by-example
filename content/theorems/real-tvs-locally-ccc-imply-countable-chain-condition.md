---
name: 'The local countable chain condition in a real topological vector space'
kind: implication
hypotheses: [real-tvs-topology, locally-ccc]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.RealVectorTopologySpace.ccc
---
## Statement

A [real topological vector space](../properties/real-tvs-topology.md)
satisfying the [local countable chain condition](../properties/locally-ccc.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Choose a neighbourhood of the origin satisfying the countable
chain condition. It is [weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md).
By the [neighbourhood bound](real-tvs-neighbourhood-cover-degrees.md)
its weak Lindelöf degree $\aleph_0$ bounds that of the whole space.
Apply the [local criterion in weakly Lindelöf spaces](locally-ccc-weakly-lindelof-implies-countable-chain-condition.md). $\blacksquare$
