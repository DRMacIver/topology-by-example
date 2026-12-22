---
name: Homeomorphism orbits in partition spaces of size at most the continuum
kind: implication
hypotheses: [partition-topology, locally-injectively-path-connected, cardinality-at-most-c]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.PartitionTopologySpace.finite_orbits_of_local_paths
---
## Statement

A [locally injectively path connected](../properties/locally-injectively-path-connected.md)
[partition space](../properties/partition-topology.md) of
[cardinality at most the continuum](../properties/cardinality-at-most-c.md)
has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

The block of a point is its least open neighbourhood, so each block
is injectively path connected. A nonsingleton block therefore contains
the image of an injective path and has size exactly $\mathfrak c$.

Two points lie in the same orbit exactly when their blocks have the
same cardinality. Indeed, a homeomorphism preserves least open
neighbourhoods, and any bijection between two different blocks extends
to a homeomorphism by using the inverse on the other block and fixing
all remaining points. Within one block we can permute the points freely.
Thus the only possible orbits are the isolated points and the points
of blocks of size $\mathfrak c$. $\blacksquare$
