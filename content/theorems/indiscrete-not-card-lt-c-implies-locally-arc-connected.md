---
name: Indiscrete spaces of cardinality at least continuum are locally arc connected
kind: implication
hypotheses: [indiscrete, ~cardinality-less-than-c]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.SmallPropertySets.locallyArcConnected_of_indiscrete_not_card_lt_continuum
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space that does not have [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) is [locally arc connected](../properties/locally-arc-connected.md).

## Proof

In an indiscrete space, the only nonempty open set is the whole space $X$, and when $|X| \ge \mathfrak{c}$ the space $X$ is arc connected. Hence every neighbourhood of any point contains the open arc-connected neighbourhood $X$. $\blacksquare$
