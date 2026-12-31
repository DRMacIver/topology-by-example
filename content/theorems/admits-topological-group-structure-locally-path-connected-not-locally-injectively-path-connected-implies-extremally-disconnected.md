---
name: Locally path-connected topological groups without local injective paths are extremally disconnected
kind: implication
hypotheses:
  - admits-topological-group-structure
  - locally-path-connected
  - ~locally-injectively-path-connected
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.extremallyDisconnected_of_admitsGroup_of_locallyPathConnected_of_not_lipc
lean_proof: "@TopologyByExample.extremallyDisconnected_of_admitsGroup_of_locallyPathConnected_of_not_lipc _ _ h1 h2 h3"
---
## Statement

Every space that [admits a topological group structure](../properties/admits-topological-group-structure.md), is [locally path connected](../properties/locally-path-connected.md), and is not [locally injectively path connected](../properties/locally-injectively-path-connected.md) is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Let $X$ be such a space and let $\pi : X \to K$ be its Kolmogorov quotient map. As proved in the [paracompactness argument](admits-topological-group-structure-locally-path-connected-not-locally-injectively-path-connected-implies-paracompact.md), the quotient $K$ is discrete. Every open subset $U \subseteq X$ is saturated, so $U = \pi^{-1}(\pi(U))$. Because $K$ is discrete, $\pi(U)$ is closed in $K$, hence $U$ is closed in $X$. Therefore $\overline{U} = U$ is open for every open set $U \subseteq X$, so $X$ is extremally disconnected. $\blacksquare$
