---
name: One-point spaces carry a real topological vector space topology
kind: implication
hypotheses: [subsingleton, ~empty-space-property]
conclusion: real-tvs-topology
status: lean
lean: TopologyByExample.SmallPropertySets.realVectorTopologySpace_of_subsingleton_nonempty
---
## Statement

Every nonempty [subsingleton](../properties/subsingleton.md) space carries a [real topological vector space topology](../properties/real-tvs-topology.md).

## Proof

A one-point space carries a unique real vector space structure (the zero vector space), and every map into a one-point space is continuous, so addition and scalar multiplication are continuous. $\blacksquare$
