---
name: The countable chain condition on an Alexandroff duplicate forces countability
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.countable-chain-condition, arg1.countable]
lean_proof: >-
  fun h ↦ Classical.byContradiction (fun hn ↦
  TopologyByExample.AlexandroffDuplicate.not_countableChainCondition hn h)
status: lean
lean: TopologyByExample.AlexandroffDuplicate.not_countableChainCondition
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
satisfies the [countable chain condition](../properties/countable-chain-condition.md),
then $X$ is [countable](../properties/countable.md).

## Proof

There is one outer singleton for each point of $X$. These singletons
are pairwise disjoint nonempty open sets. $\blacksquare$
