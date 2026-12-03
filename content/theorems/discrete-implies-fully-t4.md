---
name: Discrete spaces are fully T₄
kind: implication
hypotheses: [discrete]
conclusion: fully-t4
status: lean
lean: instance
---
## Statement

Every [discrete](../properties/discrete.md) space is [fully T₄](../properties/fully-t4.md).

## Proof

Let $X$ be a discrete space and let $\mathcal{U}$ be an open cover of $X$. The family $\mathcal{V} = \{\{x\} : x \in X\}$ is an open cover of $X$ because every singleton is open. For each $x \in X$, the only member of $\mathcal{V}$ containing $x$ is $\{x\}$, so the point-star $\bigcup\{V \in \mathcal{V} : x \in V\} = \{x\}$ lies in any member of $\mathcal{U}$ containing $x$. By the [point-star characterisation of full T₄](../properties/fully-t4.md), $X$ is fully T₄. $\blacksquare$
