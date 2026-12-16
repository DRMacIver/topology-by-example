---
name: 'Locally finite spaces have a locally finite network'
kind: implication
hypotheses: [locally-finite]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.LocallyFiniteSpace.network
cross_ids:
  pi-base: [T000677]
---
## Statement

Every [locally finite](../properties/locally-finite.md) space has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

The singletons form a network. Each point has a finite neighbourhood, which meets only finitely many singletons. Thus this network is locally finite. $\blacksquare$
