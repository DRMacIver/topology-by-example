---
name: An R₀ space with the Scott topology has a partition topology
kind: implication
hypotheses: [r0, scott]
conclusion: partition-topology
status: lean
lean: TopologyByExample.ScottTopologySpace.partition_of_r0
---
## Statement

An [R₀](../properties/r0.md) space with the [Scott topology](../properties/scott.md)
has a [partition topology](../properties/partition-topology.md).

## Proof

Let $U$ be open. Comparable points in the specialisation preorder are
topologically indistinguishable by R₀. Thus $X\setminus U$ is upper.
If a nonempty directed set has supremum in $X\setminus U$, every one
of its members lies there too, since each is comparable with the supremum.
Hence $X\setminus U$ is Scott open and $U$ is closed. $\blacksquare$
