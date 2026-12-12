---
name: A countable base is a countable $k$-network
kind: implication
hypotheses:
- second-countable
conclusion: countable-k-network
status: lean
lean: TopologyByExample.CountableKNetwork.of_secondCountable
cross_ids:
  pi-base:
  - T000271
---
## Statement

Every space with a [countable base](../properties/second-countable.md) has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

Given a compact set $K$ inside an open set $U$, all base members contained in $U$ together cover $K$. Compactness gives a finite subcover. $\blacksquare$
