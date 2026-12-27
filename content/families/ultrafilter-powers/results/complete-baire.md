---
name: 'Complete Baireness detects $P$-points'
order: 17
status: lean
lean: TopologyByExample.Canjar.completely_baire_iff
references:
  - source: kunen-medini-zdomskyy-2015-p-filters
    locator: 'Theorem 1, p. 2, and Theorem 10, pp. 7–8'
    note: 'The criterion for a single ultrafilter.'
---
## Statement

Every closed subspace of $p^J$ is Baire if and only if $p$ is
a $P$-point.

## Proof

*A $P$-point gives complete Baireness.* Each closed subspace has
a countable dense set by [second countability](../values/second-countable.md).
All its rows together form a countable family of members of $p$.
A pseudointersection in $p$ therefore gives the
[closed subspace criterion](baire-subspaces.md).

*Complete Baireness gives a $P$-point.* Otherwise there is a
[countable closed non-Baire subspace](diagrams.md). $\blacksquare$
