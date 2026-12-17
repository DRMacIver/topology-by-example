---
name: Indiscrete locally injectively path connected spaces are injectively path connected
kind: implication
hypotheses: [indiscrete, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_indiscrete_of_locallyInjectivelyPathConnectedSpace
---
## Statement

Every [indiscrete](../properties/indiscrete.md)
[locally injectively path connected](../properties/locally-injectively-path-connected.md) space is
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

For distinct points $x$ and $y$, take an open injectively path connected neighbourhood of
$x$. This nonempty open set is the whole space, so it contains an injective
path from $x$ to $y$. $\blacksquare$
