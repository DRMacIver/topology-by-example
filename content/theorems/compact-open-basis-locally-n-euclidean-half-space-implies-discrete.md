---
name: 'Prespectral spaces locally homeomorphic to an $n$-dimensional Euclidean half-space are discrete'
kind: implication
hypotheses:
  - compact-open-basis
  - locally-n-euclidean-half-space
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_prespectral_of_locallyNEuclideanHalfSpace
lean_proof: "@TopologyByExample.discreteTopology_of_prespectral_of_locallyNEuclideanHalfSpace _ _ h1 h2"
---
## Statement

Every [prespectral](../properties/compact-open-basis.md) space (one with a basis of compact open sets) that is [locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) is [discrete](../properties/discrete.md).

## Proof

Fix the dimension $n \in \mathbb{N}$ of the local model.

*Case $n = 0$.* For each $x \in X$, there is a partial homeomorphism from an open neighbourhood $U$ of $x$ onto an open subset of $\mathbb{R}^0$, which is a one-point space. Injectivity forces $U = \{x\}$, so every singleton is open and $X$ is discrete.

*Case $n = k + 1$.* We show that $X$ is empty, hence discrete. Suppose for a contradiction that there exists $x \in X$, and let $e$ be a partial homeomorphism from an open neighbourhood $U$ of $x$ onto an open subset of $\mathbb{R}^k \times [0, \infty)$. Since $X$ has a basis of compact open sets, there exists a compact open neighbourhood $K$ of $x$ contained in $U$.

Then $S = e(K)$ is compact and open in $\mathbb{R}^k \times [0, \infty)$. Because $\mathbb{R}^k \times [0, \infty)$ is Hausdorff, $S$ is also closed, hence clopen. Writing $e(x) = (v, t_0)$, consider the continuous map $f : \mathbb{R} \to \mathbb{R}^k \times [0, \infty)$ given by $f(r) = (v, \max(r, 0))$. The preimage $f^{-1}(S)$ is clopen in $\mathbb{R}$ and contains $t_0$. By connectedness of $\mathbb{R}$, we have $f^{-1}(S) = \mathbb{R}$. Hence the projection of $S$ onto the last coordinate contains $[0, \infty)$, contradicting the fact that the continuous image of a compact set $S$ in $\mathbb{R}$ is bounded above. $\blacksquare$
