---
name: 'On a P-point one can thin point-finite families to a small union'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.small_subunion_of_pointFinite
---
## Statement

An [ultrafilter](../glossary/filter-and-ultrafilter.md) $u$ on $X$
is a *P-point* here if for every sequence $A_n\in u$ some $B\in u$
has $B\setminus A_n$ finite for each $n$.

Let $(S_n)$ be a point-finite array of subsets of $X$, meaning
that each point belongs to only finitely many rows. Suppose
$I\subseteq\mathbb N$ is infinite and $S_n\notin u$ for every
$n\in I$. If $u$ is a P-point then there is an infinite
$J\subseteq I$ with $\bigcup_{n\in J}S_n\notin u$.

## Proof

Apply the P-point condition to the complements of the $S_n$,
$n\in I$. Obtain $B\in u$ with $B\cap S_n$ finite for each
$n\in I$. Any finite union of these finite sets meets only
finitely many others, by point-finiteness. Thus one can choose an
infinite $K\subseteq I$ for which the $B\cap S_n$, $n\in K$,
are pairwise disjoint.

Partition $K$ into two infinite sets. The unions of the corresponding
$B\cap S_n$ are disjoint, so at least one is outside $u$. Let $J$
be its set of indices. If the union of the $S_n$ for $n\in J$
belonged to $u$, intersecting with $B$ would give a contradiction.
$\blacksquare$
