---
name: 'Increasing cofinite rows on $\omega_1\times\mathbb N$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteRowsOmegaOne.Rows
  module: TopologyByExample.Spaces.CofiniteRowsOmegaOne
forms:
  subject: the space of increasing cofinite rows
---
## Definition

Let $X=\omega_1\times\mathbb N$, and call $\omega_1\times\{k\}$ the *row* with index $k$. The open sets are $\emptyset$ and the nonempty sets $W\subseteq X$ for which there is an $n\in\mathbb N$ such that $W$ contains no point of the rows with index less than $n$ and all but finitely many points of the union of the other rows. The number $n$ is determined by $W$: it is the least index of a row that meets $W$.

This is a topology. For two nonempty open sets with the numbers $n\le n'$ the intersection has the number $n'$. A union of nonempty open sets has the least of their numbers.

## Description

The space is [hyperconnected](hyperconnected.md) and [T₁](t1.md), and it has [cardinality $\aleph_1$](cardinality-aleph-one.md). It is [not a Baire space](baire.md). Whether it is [locally path connected](locally-path-connected.md) depends on the axioms of set theory: it is if and only if [the unit interval is a union of $\aleph_1$ disjoint nonempty closed sets](../../axioms/interval-aleph-one-closed-partition.md).
