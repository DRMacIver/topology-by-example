---
name: A σ-locally finite $k$-network is a σ-locally finite network
kind: implication
hypotheses:
- sigma-locally-finite-k-network
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.network
cross_ids:
  pi-base:
  - T000034
---
## Statement

Every space with a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md) has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

For $x$ in an open set $U$, apply the $k$-network condition to the compact singleton $\{x\}$ inside $U$. Some member of the resulting finite family contains $x$, and each is contained in $U$. $\blacksquare$
