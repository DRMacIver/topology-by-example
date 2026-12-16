---
name: Countable arc connected spaces have at most one point
kind: implication
hypotheses: [countable, arc-connected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_countable_of_injectivelyPathConnectedSpace
---
## Statement

Every countable arc connected space has at most one point.

## Proof

If two distinct points existed, an injective path between them would inject the
uncountable interval $[0,1]$ into a countable set. $\blacksquare$
