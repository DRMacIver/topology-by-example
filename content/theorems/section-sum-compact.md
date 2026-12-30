---
name: The compact and countably compact subsets of a marked sum
kind: general
concerns: {properties: [compact, countably-compact]}
status: lean
lean: TopologyByExample.SectionSum.cc_iff
---
## Statement

For $p$ free, a subset of [the marked sum](section-sum-density.md)
$X(p,a)$ is countably compact if and only if it was countably compact
in the original sum $\mathbb N\times K$. The same holds for compactness.
Each such subset occupies only finitely many rows and carries its
original subspace topology.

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
