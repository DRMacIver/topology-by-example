---
name: Locally path-connected topological groups without local injective paths are Alexandrov
kind: implication
hypotheses:
  - admits-topological-group-structure
  - locally-path-connected
  - ~locally-injectively-path-connected
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_admitsGroup_of_locallyPathConnected_of_not_lipc
lean_proof: "@TopologyByExample.alexandrovDiscrete_of_admitsGroup_of_locallyPathConnected_of_not_lipc _ _ h1 h2 h3"
---
## Statement

Every space that [admits a topological group structure](../properties/admits-topological-group-structure.md), is [locally path connected](../properties/locally-path-connected.md), and is not [locally injectively path connected](../properties/locally-injectively-path-connected.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

Let $X$ be such a space and let $\pi : X \to K$ be its Kolmogorov quotient map. As proved in the [paracompactness argument](admits-topological-group-structure-locally-path-connected-not-locally-injectively-path-connected-implies-paracompact.md), the quotient $K$ is discrete.

Let $\mathcal{S}$ be any family of open subsets of $X$. Every open set $U \in \mathcal{S}$ is saturated under $\pi$, meaning $U = \pi^{-1}(\pi(U))$. Therefore
$$\bigcap \mathcal{S} = \pi^{-1}\!\left(\bigcap_{U \in \mathcal{S}} \pi(U)\right).$$
Since $K$ is discrete, every subset of $K$ is open, so $\bigcap_{U \in \mathcal{S}} \pi(U)$ is open in $K$. By continuity of $\pi$, $\bigcap \mathcal{S}$ is open in $X$. Hence $X$ is Alexandrov. $\blacksquare$
