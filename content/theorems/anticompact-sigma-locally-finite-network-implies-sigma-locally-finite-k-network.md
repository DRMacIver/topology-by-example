---
name: In an anticompact space a σ-locally finite network is a σ-locally finite $k$-network
kind: implication
hypotheses:
- anticompact
- sigma-locally-finite-network
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.of_anticompact
cross_ids:
  pi-base:
  - T000678
---
## Statement

Every [anticompact](../properties/anticompact.md) space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md) has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

Given a compact set $K$ inside an open set $U$, choose for each $x \in K$ a network member containing $x$ and contained in $U$. The resulting family is finite because $K$ is finite. $\blacksquare$
