---
name: Spaces with a countable network are hereditarily Lindelöf
kind: implication
hypotheses:
- countable-network
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.CountableNetwork.hereditarilyLindelof
cross_ids:
  pi-base:
  - T000260
---
## Statement

Every space with a [countable network](../properties/countable-network.md) is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Intersect a countable network with an arbitrary subspace $Y$ to obtain a countable network for $Y$. Given an open cover of $Y$, choose for each network member contained in some element of the cover one such element. Every point of $Y$ lies in a network member so considered, hence the chosen elements form a countable subcover. $\blacksquare$
