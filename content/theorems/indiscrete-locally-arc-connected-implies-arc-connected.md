---
name: Indiscrete locally arc-connected spaces are arc connected
kind: implication
hypotheses: [indiscrete, locally-arc-connected]
conclusion: arc-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_indiscrete_of_locallyInjectivelyPathConnectedSpace
---
## Statement

Every [indiscrete](../properties/indiscrete.md)
[locally arc-connected](../properties/locally-arc-connected.md) space is
[arc connected](../properties/arc-connected.md).

## Proof

For distinct points $x$ and $y$, take an open arc-connected neighbourhood of
$x$. This nonempty open set is the whole space, so it contains an injective
path from $x$ to $y$. $\blacksquare$
