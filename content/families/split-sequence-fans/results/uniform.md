---
name: 'A point-countable weakly uniform basis'
order: 12
when: [discrete-fibre, separate]
status: lean
lean: TopologyByExample.SplitSequences.Data.uniform_basis
---
## Statement

Suppose $F$ is discrete and the patches are separate.
The union over $k$ of the covers by all tails of cutoff $k$ and
the uncovered singletons is a point-countable basis.
It is weakly uniform, meaning that the intersection of any
infinite family of distinct members through a point is just
that point.

## Proof

The tails form bases at the special points. A point of a cell
at level $n$ lies only in its own singleton for $k>n$.
Thus all the required singletons occur. Each cover has
[order at most two](order.md), giving point-countability and
only finitely many members through each point in a cell.
Two distinct special points never share a basis member.
Consequently no two distinct points lie together in infinitely
many members, which proves weak uniformity. $\blacksquare$
