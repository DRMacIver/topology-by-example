---
name: 'Local Lindelöfness in a real topological vector space'
kind: implication
hypotheses: [real-tvs-topology, locally-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.RealVectorTopologySpace.lindelof
---
## Statement

A [locally Lindelöf](../properties/locally-lindelof.md)
[real topological vector space](../properties/real-tvs-topology.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

Choose a Lindelöf neighbourhood of the origin.
The [neighbourhood bound for Lindelöf degree](real-tvs-neighbourhood-cover-degrees.md)
gives Lindelöf degree $\aleph_0$ for the whole space. $\blacksquare$
