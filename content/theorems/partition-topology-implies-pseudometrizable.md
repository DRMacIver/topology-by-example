---
name: Partition spaces are pseudometrizable
kind: implication
hypotheses: [partition-topology]
conclusion: pseudometrizable
status: lean
lean: TopologyByExample.PartitionTopologySpace.pseudoMetrizable
---
## Statement

Partition spaces are pseudometrizable.

## Proof

Give points in the same block distance zero and points in different
blocks distance one. This is a pseudometric since a path of two steps
between distinct blocks has at least one step of length one. The balls
of radius one are exactly the blocks and larger balls are the whole space. $\blacksquare$
