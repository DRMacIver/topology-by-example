---
name: Locally path-connected topological groups without local injective paths are ultranormal
kind: implication
hypotheses:
  - admits-topological-group-structure
  - locally-path-connected
  - ~locally-injectively-path-connected
conclusion: ultranormal
status: lean
lean: TopologyByExample.ultranormalSpace_of_admitsGroup_of_locallyPathConnected_of_not_lipc
lean_proof: "@TopologyByExample.ultranormalSpace_of_admitsGroup_of_locallyPathConnected_of_not_lipc _ _ h1 h2 h3"
---
## Statement

Every space that [admits a topological group structure](../properties/admits-topological-group-structure.md), is [locally path connected](../properties/locally-path-connected.md), and is not [locally injectively path connected](../properties/locally-injectively-path-connected.md) is [ultranormal](../properties/ultranormal.md).

## Proof

Let $X$ be such a space and let $\pi : X \to K$ be its Kolmogorov quotient map. As proved in the [paracompactness argument](admits-topological-group-structure-locally-path-connected-not-locally-injectively-path-connected-implies-paracompact.md), the quotient $K$ is discrete.

Given disjoint closed subsets $A, B \subseteq X$, the open complement $X \setminus A$ is saturated under $\pi$, so $A$ is also saturated: $A = \pi^{-1}(\pi(A))$. Because $K$ is discrete, $\pi(A)$ is open in $K$, so $A$ is open in $X$ by continuity of $\pi$. Thus $A$ is clopen with $A \subseteq A$ and $B \subseteq X \setminus A$, showing that $X$ is ultranormal. $\blacksquare$
