---
name: 'Filter trees of cocountable sets on an infinite alphabet of size at most the continuum have weight at most the continuum'
kind: general
concerns: {properties: [weight-at-most-c, cardinality-at-most-c, lindelof]}
status: lean
lean: TopologyByExample.FilterTree.weight_le
---
## Statement

Suppose $I$ is infinite of cardinality at most $\mathfrak c$ and
each member of $\mathcal F$ has countable complement. Then the
[filter tree](filter-tree-monotonically-normal.md) on $I$ has
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

There are $|I|$ finite words. A basic star is determined by its
centre and a countable set of omitted letters. There are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ possible countable sets of
letters, so the stars form a base of size at most $\mathfrak c$. $\blacksquare$
