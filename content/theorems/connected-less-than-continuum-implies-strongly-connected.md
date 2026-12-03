---
name: Connected spaces smaller than continuum are strongly connected
kind: implication
hypotheses: [connected, cardinality-less-than-c]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum
---
## Statement

Every [connected](../properties/connected.md) space of [cardinality less than the continuum](../properties/cardinality-less-than-c.md) is [strongly connected](../properties/strongly-connected.md): every continuous real-valued function on it is constant.

## Proof

Let $X$ be a connected space with $|X| < \mathfrak{c}$, and suppose a continuous function $f : X \to \mathbb{R}$ takes two distinct values $a < b$. Because $X$ is connected, its image $f(X)$ is a connected subset of $\mathbb{R}$ containing $a$ and $b$, so by the intermediate value theorem $[a, b] \subseteq f(X)$. That interval has cardinality $\mathfrak{c}$, whereas $|f(X)| \le |X| < \mathfrak{c}$, a contradiction. Hence every continuous function $f : X \to \mathbb{R}$ is constant. $\blacksquare$
