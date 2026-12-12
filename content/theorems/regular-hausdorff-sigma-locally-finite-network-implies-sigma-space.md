---
name: Every regular Hausdorff space with a σ-locally finite network is a σ-space
kind: implication
hypotheses:
- regular-hausdorff
- sigma-locally-finite-network
conclusion: sigma-space
status: lean
lean: TopologyByExample.Networks.Sigma.intro
cross_ids:
  pi-base:
  - T000150
---
## Statement

Every [regular Hausdorff](../properties/regular-hausdorff.md) space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md) is [a σ-space](../properties/sigma-space.md).

## Proof

This follows from the [definition](../properties/sigma-space.md). $\blacksquare$
