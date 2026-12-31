---
name: Injectively path connected spaces with countable compact sets have at most one point
kind: implication
hypotheses: [injectively-path-connected, compact-sets-countable]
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
