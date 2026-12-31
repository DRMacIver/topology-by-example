---
name: Two disjoint open sets approaching any given point of a marker tree
kind: general
concerns: {properties: [extremally-disconnected, has-isolated-point]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.split_open
---
## Statement

In a [tree with marker coordinates](souslin-marker-control-of-pairs.md),
each point lies in the closures of two disjoint open sets.

## Proof

Fix $x$ and choose distinct bit coordinates $i_0,i_1,\dots$.
Let $U$ and $V$ consist of the points whose codes first differ
from that of $x$ along this list at an even or odd index,
respectively. Points with no such difference lie in neither set.
The sets are disjoint and open since a prescribed first difference
involves only finitely many bits.

Take a neighbourhood of $x$ specified by finitely many bit
tests and an open colour condition. Pick an even index $n$
with $i_n$ outside those tests. Preserve the tested bits and
all earlier bits on the list, and flip the bit at $i_n$.
Starting at the root, realize these finite prescriptions on a
cone, as in the [realization theorem](souslin-colours-realization.md).
There is a node on the cone of the same colour as $x$.
This gives a point of $U$ in the neighbourhood. Use an odd
index for $V$. $\blacksquare$
