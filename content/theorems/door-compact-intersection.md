---
name: Intersections of compact subsets of a door space
kind: general
concerns: {properties: [door, compact, coherent]}
status: lean
lean: TopologyByExample.DoorSpace.compact_inter
---
## Statement

The intersection of two compact subsets of a
[door space](../properties/door.md) is compact.

## Proof

First suppose that $K,L$ are compact subsets and every point
of $K\cap L$ is isolated in the ambient space. If the intersection
were infinite, partition it into two infinite sets $A,B$.
Let $S$ consist of $A$ and all the points of $K$ that are nonisolated
in the ambient space.

If $S$ is open, then $K\setminus S$ is compact and discrete, yet
contains $B$. If $S$ is closed, then $L\cap S=A$ is compact and
discrete, again impossible. Thus $K\cap L$ is finite.

Now take any compact $K,L$ and an open cover of their intersection.
There are [only finitely many nonisolated points](door-compact-finite-nonisolated.md)
in $K\cap L$. Cover these by finitely many members and delete their
union from both $K$ and $L$. The compact remainders have finite
intersection by the first part, so finitely many more members suffice. $\blacksquare$
