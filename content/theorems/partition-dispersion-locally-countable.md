---
name: Countable dispersion and local countability in partition spaces
kind: implication
hypotheses: [partition-topology, has-countable-dispersion-set]
conclusion: locally-countable
status: lean
lean: TopologyByExample.PartitionTopologySpace.locallyCountable_of_dispersion
---
## Statement

A [partition space](../properties/partition-topology.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [locally countable](../properties/locally-countable.md).

## Proof

Each block is indiscrete, so any two of its points form a connected
subspace. Removing the dispersion set leaves at most one point of each
block. Each block is therefore countable and is an open neighbourhood
of each of its points. $\blacksquare$
