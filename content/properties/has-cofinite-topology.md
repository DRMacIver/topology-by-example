---
name: Cofinite topology
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000222
lean: TopologyByExample.HasCofiniteTopology X
lean_invariant: TopologyByExample.HasCofiniteTopology.invariant
forms:
  noun: the cofinite topology
  predicate: has the cofinite topology
  negation: does not have the cofinite topology
  plural: have the cofinite topology
  plural_negation: do not have the cofinite topology
---
## Definition

A space $X$ has the **cofinite topology** if its open sets are exactly the empty set and the subsets $U\subseteq X$ for which $X\setminus U$ is finite.

## Motivation

The cofinite topology is the coarsest [T₁](../theorems/has-cofinite-topology-implies-t1.md) topology on a set, so it shows what T₁ alone implies. It is [Noetherian](../theorems/has-cofinite-topology-implies-noetherian.md), hence compact, and highly symmetric, since every bijection of the set is a homeomorphism. On an infinite set it is [hyperconnected](../theorems/has-cofinite-topology-not-finite-implies-hyperconnected.md), so it is not Hausdorff.
