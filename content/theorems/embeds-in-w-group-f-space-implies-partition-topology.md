---
name: F-spaces embedding in W-groups have a partition topology
kind: implication
hypotheses: [embeds-in-w-group, f-space]
conclusion: partition-topology
status: lean
lean: TopologyByExample.partitionTopologySpace_of_embedsInWGroup_of_fSpace
---
## Statement

Every [F-space](../properties/f-space.md) that [embeds in a W-group](../properties/embeds-in-w-group.md) has a [partition topology](../properties/partition-topology.md).

## Proof

Every space that embeds in a W-group is [completely regular](embeds-in-w-group-implies-completely-regular.md) and a [W-space](embeds-in-w-group-implies-w-space.md), hence [Fréchet–Urysohn](w-space-implies-frechet-urysohn.md) and in particular [sequential](frechet-urysohn-implies-sequential.md). The result follows because every [sequential completely regular F-space has a partition topology](sequential-completely-regular-f-space-implies-partition-topology.md). $\blacksquare$
