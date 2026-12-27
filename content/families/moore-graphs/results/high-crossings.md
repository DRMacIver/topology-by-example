---
name: 'Bound on separated vertex sets'
order: 22
status: lean
lean: TopologyByExample.MooreGraphs.Data.Crossings.small_expansion
references:
  - source: laberge-landver-1994-reflection
    locator: 'arXiv version 1, Theorem 3, pp. 4–5'
---
## Statement

Suppose $\kappa$ is infinite and there are high crossings
above $\kappa$. Any set of vertices with a disjoint expansion
has size at most $\kappa$.

## Proof

Take a [cutoff](expansions.md) separating its labels. If there
are more than $\kappa$ labels then the cutoff is constant,
say $n$, on a subset of size greater than $\kappa$. Otherwise
a countable union of sets of size at most $\kappa$ would have
size greater than $\kappa$. A high crossing from this subset
to itself at level $n$ violates the cutoff test. $\blacksquare$
