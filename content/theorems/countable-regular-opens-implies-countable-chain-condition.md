---
name: "Finite cellularity implies the countable chain condition"
kind: implication
hypotheses: [countably-many-regular-open-sets]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.ccc
---
## Statement

A space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Every pairwise disjoint family of nonempty open sets is
[finite](finite-regular-open-algebra.md), hence countable. $\blacksquare$
