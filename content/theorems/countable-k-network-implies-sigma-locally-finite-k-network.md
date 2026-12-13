---
name: A countable $k$-network is σ-locally finite
kind: implication
hypotheses:
- countable-k-network
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.of_countable
cross_ids:
  pi-base:
  - T000352
---
## Statement

Every space with a [countable $k$-network](../properties/countable-k-network.md) has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

Write the family as a countable union of families of at most one member. Each is locally finite. $\blacksquare$
