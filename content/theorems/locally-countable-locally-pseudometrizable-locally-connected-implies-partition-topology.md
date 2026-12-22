---
name: Locally countable, locally pseudometrizable, locally connected spaces have partition topologies
kind: implication
hypotheses: [locally-countable, locally-pseudometrizable, locally-connected]
conclusion: partition-topology
status: lean
lean: TopologyByExample.partition_of_local_countable_pseudo
cross_ids:
  pi-base: [T000689]
---
## Statement

Every [locally countable](../properties/locally-countable.md),
[locally pseudometrizable](../properties/locally-pseudometrizable.md),
[locally connected](../properties/locally-connected.md) space has a
[partition topology](../properties/partition-topology.md).

## Proof

At each point choose a connected open neighbourhood inside the
intersection of a countable neighbourhood and a pseudometrizable
neighbourhood. This open set is indiscrete. Indeed, in a compatible
pseudometric, distance from any fixed point of the set has countable
connected image in the real line and so is identically zero.

If $x$ is in the closure of an open set $U$, such an indiscrete open
neighbourhood of $x$ meets $U$, hence lies in $U$. Thus every open
set is closed. $\blacksquare$
