---
name: Countable spaces have a countable network
kind: implication
hypotheses:
- countable
conclusion: countable-network
status: lean
lean: TopologyByExample.CountableNetwork.of_countable
cross_ids:
  pi-base:
  - T000259
---
## Statement

Every [countable](../properties/countable.md) space has a [countable network](../properties/countable-network.md).

## Proof

The family of all singletons is a countable network. $\blacksquare$
