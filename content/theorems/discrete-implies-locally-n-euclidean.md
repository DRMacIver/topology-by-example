---
name: Discrete spaces are locally n-Euclidean
kind: implication
hypotheses: [discrete]
conclusion: locally-n-euclidean
status: lean
lean: TopologyByExample.LocalModels.fixed_of_discrete
---
## Statement

Every [discrete](../properties/discrete.md) space is [locally $n$-Euclidean](../properties/locally-n-euclidean.md).

## Proof

In a discrete space every singleton $\{x\}$ is open and homeomorphic to $\mathbb{R}^0$, giving a uniform local chart dimension of $0$. $\blacksquare$
