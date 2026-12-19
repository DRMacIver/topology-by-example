---
name: Borel’s conjecture
abbreviation: BC
lean: TopologyByExample.SelectionPrinciples.BorelConjecture
consistency: 'The countable support iteration of Laver forcing of length $\omega_2$ over a model of CH gives Borel’s conjecture.'
references:
  - {source: laver-1976-consistency-borel-conjecture, locator: 'p. 152 and pp. 167–168', note: 'consistency of Borel’s conjecture'}
---
## Statement

Every set of reals of [strong measure zero](../theorems/delta-strong-measure-zero.md)
is countable. In other words, if $X\subseteq\mathbb R$ is uncountable,
there are positive radii $r_n$ such that no sequence of open balls of
those radii covers $X$.

An equivalent [formulation by finite partitions](../theorems/borel-conjecture-partitions.md)
makes it possible to test the conjecture using only sequences of
natural numbers. In the [Laver model](../theorems/borel-conjecture-laver.md)
the obstruction to a cover is visible in a single coordinate of the iteration.
