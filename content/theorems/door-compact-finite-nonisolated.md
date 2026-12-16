---
name: Compact subsets of a door space meet only finitely many nonisolated points
kind: general
concerns: {properties: [door, compact]}
status: lean
lean: TopologyByExample.DoorSpace.finite_nonisolated
---
## Statement

In a [door space](../properties/door.md) $X$ each compact subset contains
only finitely many points that are nonisolated in $X$.

## Proof

Recall that two nonisolated points
[cannot have disjoint open neighbourhoods](door-implies-van-douwen-d-space.md).
Consequently, if a set $A$ of nonisolated points misses an open
neighbourhood of another nonisolated point, every subset of $A$ is
closed. Indeed no nonempty subset of $A$ is open. Thus $A$ is closed
and discrete.

Suppose a compact set $K$ contains infinitely many nonisolated points.
Partition these into two infinite sets $A,B$. If $A$ is open, the
observation applies to $B$. If $A$ is closed, its complement is an open
neighbourhood of every point of $B$, so the observation applies to
$A$. In either case $K$ contains an infinite closed discrete subspace,
which is impossible. $\blacksquare$
