---
name: 'Locally ccc monotonically normal spaces are locally Lindelöf'
kind: implication
hypotheses: [monotonically-normal, locally-ccc]
conclusion: locally-lindelof
status: lean
lean: TopologyByExample.AlphaMonotone.locallyLindelof
---
## Statement

Every [locally ccc](../properties/locally-ccc.md)
[monotonically normal](../properties/monotonically-normal.md)
space is [locally Lindelöf](../properties/locally-lindelof.md).

## Proof

Choose a neighbourhood of each point satisfying the countable
chain condition. Each of these subspaces is
[monotonically normal](subspace-monotonically-normal.md), so is
[hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md)
and in particular Lindelöf. $\blacksquare$
