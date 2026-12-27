---
name: 'A test for Lindelöfness by pointwise bounds'
order: 1
status: lean
lean: TopologyByExample.MichaelScale.Family.lindelof_iff_bounds
---
## Statement

Let $A$ be any family of infinite subsets of $\mathbb N$ and write
$a(n)$ for the $n$th element of $a$, starting at $0$. Isolate $A$
in $M(A)=A\cup\mathrm{Fin}$. Then $M(A)$ is Lindelöf if and only if
for each $g\in\mathbb N^{\mathbb N}$ only countably many $a\in A$
satisfy $a(n)\leq g(n)$ for every $n$.

## Proof

*Necessity.* The condition on the enumeration describes a closed subset of Cantor
space disjoint from $\mathrm{Fin}$. Indeed it requires at least $n+1$
ones in positions $0,\ldots,g(n)$ for each $n$. Its trace is closed
discrete in $M(A)$, hence countable if the space is Lindelöf.

*Sufficiency.* Cover the countable core using countably many members of
a given open cover. Choose ordinary open patches inside them around
the core points. The complement of their union in Cantor space is
compact and misses every finite set. For each $n$, compactness gives
a uniform cutoff by which $n+1$ ones have appeared. This bounds the
enumerations of the remaining points, so countably many more members
suffice. $\blacksquare$
