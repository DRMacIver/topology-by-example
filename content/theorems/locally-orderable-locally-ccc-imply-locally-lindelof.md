---
name: 'Lindelöf neighbourhoods in locally ccc locally orderable spaces'
kind: implication
hypotheses: [locally-orderable, locally-ccc]
conclusion: locally-lindelof
status: lean
lean: TopologyByExample.LocallyOrderableSpace.locallyLindelof_of_locallyCCC
---
## Statement

Every [locally orderable](../properties/locally-orderable.md)
space satisfying the [local countable chain condition](../properties/locally-ccc.md)
is [locally Lindelöf](../properties/locally-lindelof.md).

## Proof

At each point take the interior of the intersection of an orderable
neighbourhood with a neighbourhood satisfying the countable chain
condition. This is a generalized ordered space by restriction of the
first order. It has the countable chain condition by openness in the
second neighbourhood. It is therefore
[hereditarily Lindelöf](go-space-countable-chain-condition-implies-hereditarily-lindelof.md),
giving the required Lindelöf neighbourhood. $\blacksquare$
