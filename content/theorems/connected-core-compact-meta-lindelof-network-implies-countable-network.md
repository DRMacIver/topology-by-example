---
name: Connected core-compact meta-Lindelöf spaces with a σ-locally finite network have a countable network
kind: implication
hypotheses: [meta-lindelof, connected, core-compact, sigma-locally-finite-network]
conclusion: countable-network
status: lean
lean: TopologyByExample.countableNetwork_of_connected_coreCompact_metaLindelof_network
---
## Statement

Every [connected](../properties/connected.md)
[core-compact](../properties/core-compact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [countable network](../properties/countable-network.md).

## Proof

Every point has an
[open neighbourhood with a countable network](core-compact-sigma-locally-finite-network-implies-countable-tightness.md).
Take a point-countable open refinement of this cover. Each member still
has a countable network, by taking traces, and hence is
[separable](countable-network-implies-hereditarily-separable.md).
Each member meets only countably many others, since each of those
contains a point of a fixed countable dense subset of the member.

By the [intersection graph argument](connected-locally-countable-meta-lindelof-implies-countable.md),
connectedness gives a countable subcover. Each member is
[Lindelöf](countable-network-implies-hereditarily-lindelof.md),
so the space is Lindelöf. Its σ-locally finite network is therefore
[countable](sigma-locally-finite-network-lindelof-implies-countable-network.md). $\blacksquare$
