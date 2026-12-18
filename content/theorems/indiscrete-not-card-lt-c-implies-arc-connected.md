---
name: Indiscrete spaces of cardinality at least continuum are arc connected
kind: implication
hypotheses: [indiscrete, ~cardinality-less-than-c]
conclusion: arc-connected
status: lean
lean: TopologyByExample.SmallPropertySets.arcConnected_of_indiscrete_not_card_lt_continuum
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space that does not have [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) is [arc connected](../properties/arc-connected.md).

## Proof

Let $x, y \in X$ be distinct points. Because $|X| \ge \mathfrak{c} = |[0, 1]|$, there is an injection $f : [0, 1] \to X$. Swapping at most two values of $f$ yields an injection $\gamma : [0, 1] \to X$ with $\gamma(0) = x$ and $\gamma(1) = y$. Since $X$ carries the indiscrete topology, every map into $X$ is continuous, so $\gamma$ is an injective continuous path from $x$ to $y$. $\blacksquare$
