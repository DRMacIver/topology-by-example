---
name: Countably infinite spaces are countable
kind: implication
hypotheses: [countably-infinite]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_cardinalityAleph0
cross_ids:
  pi-base: [T000454]
---
## Statement

Every [countably infinite](../properties/countably-infinite.md) space is
[countable](../properties/countable.md).

## Proof

A bijection from the space to $\mathbb{N}$ is in particular an injection.
$\blacksquare$
