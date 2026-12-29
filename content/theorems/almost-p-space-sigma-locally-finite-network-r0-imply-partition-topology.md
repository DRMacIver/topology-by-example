---
name: '$R_0$ almost P-spaces with a σ-locally finite network have partition topologies'
kind: implication
hypotheses: [sigma-locally-finite-network, r0, almost-p-space]
conclusion: partition-topology
status: lean
lean: TopologyByExample.AlmostPSpace.partition_of_r0_sigmaNetwork
---
## Statement

An [$R_0$](../properties/r0.md)
[almost P-space](../properties/almost-p-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [partition topology](../properties/partition-topology.md).

## Proof

Every open set contains the closure of each of its points by $R_0$.
At each point the intersection of all open neighbourhoods has
[nonempty interior](almost-p-space-sigma-locally-finite-network-criterion.md).
These conditions [make every open set closed](point-closures-and-saturations-imply-partition-topology.md).
$\blacksquare$
