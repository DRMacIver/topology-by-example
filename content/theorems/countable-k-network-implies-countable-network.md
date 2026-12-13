---
name: A countable $k$-network is a countable network
kind: implication
hypotheses:
- countable-k-network
conclusion: countable-network
status: lean
lean: TopologyByExample.CountableKNetwork.network
cross_ids:
  pi-base:
  - T000011
---
## Statement

Every space with a [countable $k$-network](../properties/countable-k-network.md) has a [countable network](../properties/countable-network.md).

## Proof

For $x$ in an open set $U$, apply the $k$-network condition to the compact singleton $\{x\}$ inside $U$. Some member of the resulting finite family contains $x$, and each is contained in $U$. $\blacksquare$
