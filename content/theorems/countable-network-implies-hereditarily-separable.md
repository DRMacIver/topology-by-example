---
name: Spaces with a countable network are hereditarily separable
kind: implication
hypotheses:
- countable-network
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.CountableNetwork.hereditarilySeparable
cross_ids:
  pi-base:
  - T000093
---
## Statement

Every space with a [countable network](../properties/countable-network.md) is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Intersect a countable network with an arbitrary subspace $Y$ to obtain a countable network for $Y$. Choose one point of each nonempty member of this network. The chosen points form a countable dense set since every nonempty open set contains a nonempty network member. $\blacksquare$
