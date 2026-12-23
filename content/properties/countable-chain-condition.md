---
name: Countable chain condition
aliases: [ccc, Suslin property]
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

## Motivation

The countable chain condition limits how many pairwise disjoint open sets a space can have. Every [separable](../theorems/separable-implies-countable-chain-condition.md) space satisfies it, and for [metrizable](metrizable.md) spaces the converse holds. Unlike separability, it does not ask for a small dense set: the [cocountable topology on the reals](../spaces/cocountable-reals/index.md) satisfies it but is not separable. A [paracompact space with the countable chain condition is Lindelöf](../theorems/paracompact-countable-chain-condition-implies-lindelof.md).
