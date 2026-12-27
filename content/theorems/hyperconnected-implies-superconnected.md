---
name: "Dense open sets and superconnectedness"
kind: implication
hypotheses: [hyperconnected]
conclusion: superconnected
status: lean
lean: TopologyByExample.SuperconnectedSpace.of_hyperconnected
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space is [superconnected](../properties/superconnected.md).

## Proof

Each nonempty open set has the whole space as its closure. Given a
nonempty family of such sets, any point of the first set belongs to
every closure. $\blacksquare$
