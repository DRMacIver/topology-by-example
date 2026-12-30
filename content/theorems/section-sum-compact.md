---
name: 'The compact and the countably compact subsets of a marked sum of a free ultrafilter are those of the ordinary sum'
kind: general
concerns: {properties: [compact, countably-compact]}
status: lean
lean: TopologyByExample.SectionSum.compact_subsets
---
## Statement

Let $p$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md) on
$\mathbb N$ and let $X(p,a)$ be a [marked sum](section-sum-density.md) of
copies of a space $K$. A subset of $X(p,a)$ is
[countably compact](../properties/countably-compact.md) if and only if it is
countably compact in the ordinary sum $\mathbb N\times K$, and it is
[compact](../properties/compact.md) if and only if it is compact in the
ordinary sum. Every countably compact subset meets only finitely many rows,
and the two topologies induce the same topology on it.

## Proof

Coarsening preserves both properties. Suppose $A$ is countably compact
in $X(p,a)$, and let $R$ consist of the indices of rows meeting $A$.
If $R$ is infinite, split it into two infinite parts and choose a part
$B\notin p$. Write $\pi$ for the row index. The open sets
$$
\pi^{-1}\big((\mathbb N\setminus B)\cup[0,k)\big),\qquad k\in\mathbb N,
$$
form an increasing cover of $A$ with no finite subcover.

Thus $R$ is finite. For every originally open $U$, adding the rows
outside $R$ gives an open set in $X(p,a)$ with the same trace on $A$,
since the complement of $R$ belongs to $p$. This proves the converse
for countable compactness and also for compactness. $\blacksquare$
