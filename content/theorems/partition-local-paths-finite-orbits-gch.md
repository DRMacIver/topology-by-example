---
name: Homeomorphism orbits in larger partition spaces under GCH
kind: implication
hypotheses: [partition-topology, locally-injectively-path-connected, cardinality-at-most-2-to-c]
conclusion: finitely-many-orbits
axioms: [gch]
status: lean
lean: TopologyByExample.PartitionTopologySpace.finite_orbits_of_local_paths_gch
---
## Statement

Assume the [generalized continuum hypothesis](../axioms/gch.md).
A [locally injectively path connected](../properties/locally-injectively-path-connected.md)
[partition space](../properties/partition-topology.md) of
[cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md)
has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

As in the [case of size at most the continuum](partition-local-paths-finite-orbits.md),
the orbits correspond to block sizes and each nonsingleton block has
cardinality at least $\mathfrak c$. Under GCH the upper bound
$2^{\mathfrak c}$ is the successor of $\mathfrak c$, so the only
possible sizes are $1$, $\mathfrak c$ and $\mathfrak c^+$. $\blacksquare$
