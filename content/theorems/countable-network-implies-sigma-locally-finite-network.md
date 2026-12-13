---
name: A countable network is σ-locally finite
kind: implication
hypotheses:
- countable-network
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.of_countable
cross_ids:
  pi-base:
  - T000029
---
## Statement

Every space with a [countable network](../properties/countable-network.md) has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Write the family as a countable union of families of at most one member. Each is locally finite. $\blacksquare$
