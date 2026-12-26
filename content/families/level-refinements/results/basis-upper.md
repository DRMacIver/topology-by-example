---
name: A base of size at most $2^{\mathfrak c}$
order: 16
status: lean
lean: TopologyByExample.LevelRefinement.Beta.basis_upper
---
## Statement

Every $X_h$ admits a base of cardinality at most $2^{\mathfrak c}$.

## Proof

Take basic differences $\widehat A\setminus S$, with $A\subseteq\mathbb N$
and $S$ small. These suffice since the $\widehat A$ form a base of
$\beta\mathbb N$. There are $\mathfrak c$ possibilities for $A$.
Each $S$ is countable, as a countable union of finite sets. On a set of
[cardinality $2^{\mathfrak c}$](../../../spaces/stone-cech-naturals/results/cardinality.md)
there are at most $(2^{\mathfrak c})^{\aleph_0}=2^{\mathfrak c}$ nonempty
countable subsets, by taking ranges of sequences. Allowing the empty
set as well leaves the bound unchanged. $\blacksquare$
