---
name: Hereditarily separable spaces have countable spread
kind: implication
hypotheses: [hereditarily-separable]
conclusion: countable-spread
status: lean
lean: TopologyByExample.countableSpread_of_hereditarilySeparable
---
## Statement

Every [hereditarily separable](../properties/hereditarily-separable.md) space has
[countable spread](../properties/countable-spread.md).

## Proof

A discrete subspace has a countable dense subset. Each singleton in the
subspace is open and must meet that subset, so the subset is the whole
subspace. $\blacksquare$
