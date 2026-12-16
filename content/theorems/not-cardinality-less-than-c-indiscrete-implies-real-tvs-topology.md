---
name: 'Vector structures on large indiscrete spaces'
kind: implication
hypotheses: [~cardinality-less-than-c, indiscrete]
conclusion: real-tvs-topology
status: lean
lean: TopologyByExample.RealVectorTopologySpace.of_large
cross_ids:
  pi-base: [T000881]
---
## Statement

Every indiscrete space of cardinality at least the continuum admits a real topological vector space structure.

## Proof

For a set $X$ of this size, the finitely supported functions from $X$
to $\mathbb R$ form a real vector space of cardinality $|X|$. Indeed,
a function is specified by finitely many pairs of points and values,
and the unit vectors alone give the matching lower bound.
Transfer the vector operations along a bijection. Both addition and
scalar multiplication are continuous into the indiscrete topology.
$\blacksquare$
