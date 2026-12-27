---
name: "Clopen sets in a partition topology"
kind: implication
hypotheses: [countably-many-clopen-sets, partition-topology]
conclusion: countably-many-open-sets
status: lean
lean: TopologyByExample.CountablyManyOpenSets.of_partition
---
## Statement

A [partition topology](../properties/partition-topology.md) with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
has [countably many open sets](../properties/countably-many-open-sets.md).

## Proof

In a partition topology every open set is clopen. $\blacksquare$
