---
name: A σ-locally finite base is a σ-locally finite $k$-network
kind: implication
hypotheses:
- sigma-locally-finite-base
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis
cross_ids:
  pi-base:
  - T000137
---
## Statement

Every space with a [σ-locally finite base](../properties/sigma-locally-finite-base.md) has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

Given a compact set $K$ inside an open set $U$, all base members contained in $U$ together cover $K$. Compactness gives a finite subcover. $\blacksquare$
