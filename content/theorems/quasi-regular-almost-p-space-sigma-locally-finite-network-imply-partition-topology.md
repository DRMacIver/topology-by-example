---
name: Quasi-regular almost P-spaces with a σ-locally finite network have partition topologies
kind: implication
hypotheses: [sigma-locally-finite-network, almost-p-space, quasi-regular]
conclusion: partition-topology
status: lean
lean: TopologyByExample.AlmostPSpace.partition_of_quasiRegular_sigmaNetwork
---
## Statement

A [quasi-regular](../properties/quasi-regular.md)
[almost P-space](../properties/almost-p-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [partition topology](../properties/partition-topology.md).

## Proof

Each nonempty open set contains the closure of a nonempty open
set, hence the closure of a singleton. For each point the intersection
of its open neighbourhoods has
[nonempty interior](almost-p-space-sigma-locally-finite-network-criterion.md).
The [partition criterion](point-closures-and-saturations-imply-partition-topology.md)
now applies. $\blacksquare$
