---
name: Discrete spaces are locally n-Euclidean half-space
kind: implication
hypotheses: [discrete]
conclusion: locally-n-euclidean-half-space
status: lean
lean: TopologyByExample.LocalModels.fixed_of_discrete
---
## Statement

Every [discrete](../properties/discrete.md) space is [locally $n$-Euclidean half-space](../properties/locally-n-euclidean-half-space.md).

## Proof

In a discrete space every singleton $\{x\}$ is open and homeomorphic to the $0$-dimensional half-space $\mathbb{R}^0$, giving a uniform local chart dimension of $0$. $\blacksquare$
