---
name: Every regular Hausdorff space with a countable $k$-network is an $\aleph_0$-space
kind: implication
hypotheses:
- regular-hausdorff
- countable-k-network
conclusion: aleph-zero-space
status: lean
lean: TopologyByExample.Networks.AlephZero.intro
cross_ids:
  pi-base:
  - T000117
---
## Statement

Every [regular Hausdorff](../properties/regular-hausdorff.md) space with a [countable $k$-network](../properties/countable-k-network.md) is [an $\aleph_0$-space](../properties/aleph-zero-space.md).

## Proof

This follows from the [definition](../properties/aleph-zero-space.md). $\blacksquare$
