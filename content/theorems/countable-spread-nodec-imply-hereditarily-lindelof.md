---
name: 'Nodec spaces of countable spread are hereditarily Lindelöf'
kind: implication
hypotheses: [countable-spread, nodec]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.Cardinals.hereditarilyLindelof_of_nodec
---
## Statement

Every [nodec](../properties/nodec.md) space of
[countable spread](../properties/countable-spread.md) is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Each subspace is [nodec](subspace-nodec.md) and has countable spread,
since any discrete subset of it is discrete in the original space.
Countable spread gives both [countable extent](countable-spread-implies-countable-extent.md)
and the [countable chain condition](countable-spread-implies-countable-chain-condition.md).
The latter gives [weak Lindelöfness](countable-chain-condition-implies-weakly-lindelof.md).
Thus the subspace is
[Lindelöf](weakly-lindelof-nodec-countable-extent-imply-lindelof.md). $\blacksquare$
