---
name: 'Has a σ-point-finite base'
role: secondary
counted: false
lean: (TopologyByExample.HasSigmaPointFiniteBase X)
lean_invariant: TopologyByExample.HasSigmaPointFiniteBase.invariant
forms:
  noun: 'σ-point-finite base'
  predicate: 'has a σ-point-finite base'
  negation: 'has no σ-point-finite base'
  plural: 'have a σ-point-finite base'
  plural_negation: 'have no σ-point-finite base'
---
## Definition

A space $X$ has a **σ-point-finite base** if it has a base
$\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n$ such that,
for each $n$ and each $x\in X$, only finitely many members of
$\mathcal B_n$ contain $x$.

## Motivation

This condition follows both from a
[σ-disjoint base](../theorems/sigma-disjoint-base-implies-sigma-point-finite-base.md)
and from a
[σ-locally finite base](../theorems/sigma-locally-finite-base-implies-sigma-point-finite-base.md).
It also arises by taking point-finite refinements of the successive
covers of a [development in a metacompact space](../theorems/developable-metacompact-imply-sigma-point-finite-base.md).
Collecting the families gives a
[point-countable base](../theorems/sigma-point-finite-base-implies-point-countable-base.md).
