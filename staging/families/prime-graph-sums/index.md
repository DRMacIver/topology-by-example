---
name: Sums of uniquely homogeneous graphs of all prime exponents
parameters: 'a nonempty countable set $L$'
conditions:
  - id: finite-rows
    statement: '$L$ is finite'
    lean: 'Finite L'
  - id: infinite-rows
    statement: '$L$ is infinite'
    lean: 'Infinite L'
lean:
  binders: '(L : Type) [TopologicalSpace L] [DiscreteTopology L] [Countable L] [Nonempty L]'
  space: TopologyByExample.SharpGraphs.PrimeGraphSum L
  module: TopologyByExample.Spaces.SharpGraphs.GraphSums
forms:
  subject: a sum of uniquely homogeneous graphs of all prime exponents
---
## Definition

Let $L$ be a nonempty countable set. For every prime number $p$ let $A_p$ be the
[quadratic transversal graph](../quadratic-transversal-graphs/index.md) over the field with $p$ elements with the given set $L$, where $D$ has one element and
$J$ is empty. The space $X$ is the disjoint sum of the spaces $A_p$ over all primes $p$.

## Description

Each $A_p$ is [connected](results/homeomorphisms.md), [separable](../quadratic-transversal-graphs/values/separable.md),
[metrizable](../quadratic-transversal-graphs/values/metrizable.md) and
[uniquely homogeneous](../quadratic-transversal-graphs/values/uniquely-homogeneous.md), and its homeomorphism group is
[abelian](../quadratic-transversal-graphs/values/abelian-homeomorphism-group.md) of [exponent $p$](results/homeomorphisms.md). So the summands are pairwise
not homeomorphic, and [every homeomorphism preserves them](results/homeomorphisms.md). The homeomorphism group of $X$ is the product of the groups of
the summands. It is [abelian](values/abelian-homeomorphism-group.md), but [not a torsion group](values/torsion-homeomorphism-group.md), although all its factors are torsion groups.

The orbits are the summands. So they are [open](values/open-orbits.md), and there are [infinitely many](values/finitely-many-orbits.md). The set $L$ decides whether the
homeomorphism group is a topological group with the compact-open topology. It is one for [finite $L$](values/compact-open-homeo-group.md) and is not one for
[infinite $L$](values/not-compact-open-homeo-group.md).
