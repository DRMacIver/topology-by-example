---
name: Countable difference sets in products of finite groups
kind: general
concerns: {properties: [countable-sets-closed, admits-topological-group-structure]}
status: lean
lean: TopologyByExample.DenseCube.not_countableSetsClosed
---
## Statement

Let $D$ be a finite group with any topology and $I$ any index set.
In every infinite subgroup $H$ of $D^I$ with the subspace topology
there is a [countable subset that is not closed](../properties/countable-sets-closed.md).

## Proof

Write the operation additively. Choose distinct $a_n\in H$. The set
$$A=\{a_m-a_n:m,n\in\mathbb N,\ m\ne n\}$$
is countable and misses zero. Each neighbourhood of zero contains
all points of $H$ vanishing on some finite $F\subseteq I$. Only
finitely many restrictions to $F$ are possible, so some $a_m,a_n$
with $m\ne n$ have the same restriction. Their difference belongs to
the neighbourhood, giving $0\in\overline A$. $\blacksquare$
