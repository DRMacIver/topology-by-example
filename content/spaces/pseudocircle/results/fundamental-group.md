---
name: The fundamental group is infinite cyclic
status: lean
lean: TopologyByExample.Pseudocircle.fundamentalGroup
order: 4
---
## Statement

The fundamental group of the [pseudocircle](../index.md) is isomorphic
to $\mathbb Z$ at every basepoint.

## Proof

The four upward steps from $a_i$ to $b_j$ join all points by paths.
Use $a_0$ as basepoint and take the following paths from it. Use the
constant path at $a_0$, the direct steps to $b_0$ and $b_1$, and the
path through $b_0$ to $a_1$ that finishes by reversing the step
from $a_1$ to $b_0$.

The [generators given by the upward steps](../../../theorems/alexandrov-fundamental-group-generators.md)
are trivial for the three steps used to form these paths, by
cancellation. This leaves only the step from $a_1$ to $b_1$ and
shows that the fundamental group is cyclic.

By the degree-one Hurewicz theorem its abelianisation is the
[first homology group](first-homology.md), which is infinite cyclic.
A cyclic group is already abelian, so the result follows. $\blacksquare$
