---
name: Every one-point space is a real topological vector space
kind: implication
hypotheses: [subsingleton, ~empty-space-property]
conclusion: real-tvs-topology
status: lean
lean: TopologyByExample.vectorTopology_of_singleton
---
## Statement

Every [nonempty](../properties/empty-space-property.md) space with
[at most one point](../properties/subsingleton.md) admits a
[real topological vector space structure](../properties/real-tvs-topology.md).

## Proof

Take the unique point as the zero vector. Both addition and scalar
multiplication are constant, hence continuous. $\blacksquare$
