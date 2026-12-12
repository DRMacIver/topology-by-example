---
name: Countable spread implies the countable chain condition
kind: implication
hypotheses: [countable-spread]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.ccc_of_countableSpread
---
## Statement

Every space of [countable spread](../properties/countable-spread.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Choose one point from each member of a pairwise disjoint family of nonempty
open sets. Each member contains exactly one chosen point, so the chosen
points form a discrete subspace. It is countable, and the family is in
bijection with it. $\blacksquare$
