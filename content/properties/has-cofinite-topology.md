---
name: Cofinite topology
aliases: []
role: secondary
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

The cofinite topology is the coarsest [T₁](t1.md) topology on any set, making it a canonical extremal example in separation theory. On an infinite set it is [compact](compact.md), [Noetherian](noetherian.md), and [hyperconnected](hyperconnected.md), yet fails to be [Hausdorff](t2.md), and it coincides with the Zariski topology on the affine line over an algebraically closed field. Characterising spaces that carry the cofinite topology isolates this minimal T₁ behaviour directly.
