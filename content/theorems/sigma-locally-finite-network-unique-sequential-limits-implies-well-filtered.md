---
name: 'A $\sigma$-locally finite network and unique sequential limits imply well-filteredness'
kind: implication
hypotheses: [sigma-locally-finite-network, unique-sequential-limits]
conclusion: well-filtered
status: lean
lean: TopologyByExample.SequentialNetwork.filtered_network
---
## Statement

A space with a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md)
and [unique sequential limits](../properties/unique-sequential-limits.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

Each compact subspace inherits the network and is Lindelöf,
so it [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md).
Apply the [compact subspace criterion](compact-networks-unique-limits-well-filtered.md).
$\blacksquare$

## Consequence

Under these hypotheses any [$k_2$-space](../properties/k2-space.md)
is [sequential](sigma-network-k2-well-filtered-r0-sequential.md), since
unique sequential limits already imply
[$T_1$](unique-sequential-limits-implies-t1.md) and hence $R_0$.
