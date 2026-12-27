---
name: Density of uncountable cofinite subspaces under a rank hypothesis
kind: general
concerns: {properties: [has-cofinite-topology, countable]}
status: lean
lean: TopologyByExample.HasClosedInitialSegments.dense_cofinite
---
## Statement

Let $r:X\to L$ be an injection into a linearly ordered set and
suppose $F\cap\{z:r(z)<a\}$ is closed for every proper closed
$F\subset X$ and every $a\in L$. Every uncountable subspace of $X$
with the [cofinite topology](../properties/has-cofinite-topology.md)
is dense.

## Proof

Suppose $S$ is such a subspace and $F=\overline S$ is proper.
For each $x\in S$ the set of $y\in S$ with $r(y)<r(x)$ is then
closed in $S$. It misses $x$, so it is finite. Its cardinality
strictly increases with $r(x)$. This gives an injection of $S$
into $\mathbb N$, a contradiction. $\blacksquare$
