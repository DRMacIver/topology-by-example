---
name: 'Size of the homogeneous product'
status: lean
lean: TopologyByExample.HomogeneousSigma.cardinality
order: 5
---
## Statement

For $\lambda=\max\{|X|,|I|\}$ one has
$|S(X,I)|=\lambda^{\aleph_0}$.

## Proof

*Upper bound.* A tuple is determined by its graph on its
support, a countable subset of $A\times X$. The latter set has
cardinality $\lambda$, so its nonempty countable subsets can be
listed by at most $\lambda^{\aleph_0}$ sequences. The empty graph
adds at most one more tuple.

*Lower bound.* Fix an injection $d:A\times\mathbb N\to A$ and
at each coordinate choose an alternative to its base value. Given
a sequence $(j_n)$ in $A$, use the alternatives precisely at
$d(j_n,n)$ for $n\in\mathbb N$. The support recovers the sequence
by injectivity of $d$. $\blacksquare$
