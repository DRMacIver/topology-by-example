---
name: Every regular Hausdorff space with a σ-locally finite $k$-network is an $\aleph$-space
kind: implication
hypotheses:
- regular-hausdorff
- sigma-locally-finite-k-network
conclusion: aleph-space
status: lean
lean: TopologyByExample.Networks.Aleph.intro
cross_ids:
  pi-base:
  - T000197
---
## Statement

Every [regular Hausdorff](../properties/regular-hausdorff.md) space with a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md) is [an $\aleph$-space](../properties/aleph-space.md).

## Proof

This follows from the [definition](../properties/aleph-space.md). $\blacksquare$
