---
name: Countable chain condition
aliases: [ccc, Suslin property]
role: secondary
cross_ids:
  steen-seebach: countable-chain-condition
  pi-base: P000029
lean: "∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable"
lean_invariant: TopologyByExample.Homeomorph.countableChainCondition_iff
forms:
  noun: countable chain condition
  predicate: satisfies the countable chain condition
  negation: does not satisfy the countable chain condition
  plural: satisfy the countable chain condition
  plural_negation: do not satisfy the countable chain condition
---
## Definition

A space $X$ satisfies the **countable chain condition** if every family of
pairwise disjoint nonempty open subsets of $X$ is countable.
