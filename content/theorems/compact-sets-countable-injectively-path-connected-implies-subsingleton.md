---
name: The compact image of an injective path
kind: implication
hypotheses: [compact-sets-countable, injectively-path-connected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.CompactSetsCountable.subsingleton
---
## Statement

An [injectively path connected](../properties/injectively-path-connected.md)
space in which [every compact set is countable](../properties/compact-sets-countable.md)
has [at most one point](../properties/subsingleton.md).

## Proof

Two distinct points would be joined by an injective path. Its image
is compact by continuity and uncountable by injectivity. $\blacksquare$
