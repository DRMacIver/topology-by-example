---
name: Countable σ-connected T₁ spaces have at most one point
kind: implication
hypotheses: [countable, sigma-connected, t1]
conclusion: subsingleton
status: lean
lean: TopologyByExample.RadialMore.subsingleton_of_countable_sigmaConnected
---
## Statement

A [countable](../properties/countable.md) [σ-connected](../properties/sigma-connected.md)
[$T_1$](../properties/t1.md) space has [at most one point](../properties/subsingleton.md).

## Proof

The partition into singletons is countable and each part is closed.
By σ-connectedness there is at most one part. $\blacksquare$
