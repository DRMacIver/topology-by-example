---
name: "Ultraconnected spaces are superconnected"
kind: implication
hypotheses: [ultraconnected]
conclusion: superconnected
status: lean
lean: TopologyByExample.SuperconnectedSpace.of_ultraconnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space is
[superconnected](../properties/superconnected.md).

## Proof

Any two nonempty closed sets meet. Indeed, choose one point in each
and intersect their closures. Since the intersection of two closed
sets is closed, induction gives a common point of any nonempty finite
family of nonempty closed sets. Apply this to the closures of the
given open sets. $\blacksquare$
