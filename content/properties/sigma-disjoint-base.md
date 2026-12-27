---
name: 'Has a σ-disjoint base'
role: secondary
counted: false
lean: (TopologyByExample.HasSigmaDisjointBase X)
lean_invariant: TopologyByExample.HasSigmaDisjointBase.invariant
forms:
  noun: 'σ-disjoint base'
  predicate: 'has a σ-disjoint base'
  negation: 'has no σ-disjoint base'
  plural: 'have a σ-disjoint base'
  plural_negation: 'have no σ-disjoint base'
---
## Definition

A space $X$ has a **σ-disjoint base** if it has a base
$\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n$ such that distinct
members of each $\mathcal B_n$ are disjoint.

## Motivation

Within one family a point can lie in at most one member.
This gives a [σ-point-finite base](../theorems/sigma-disjoint-base-implies-sigma-point-finite-base.md).
Disjointness also makes it possible to count entire families
using cellularity. Under the
[countable chain condition](../theorems/sigma-disjoint-base-ccc-imply-second-countable.md)
the space is second countable.
