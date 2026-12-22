---
name: Analytic and coanalytic sets
aliases: [analytic set, coanalytic set, Suslin set, projective hierarchy]
topics: [metric-and-polish, set-theory-and-cardinals]
summary: Continuous images of Polish spaces (analytic sets), their complements (coanalytic sets), and the projective hierarchy in descriptive set theory.
---
## Definition

Let $X$ be a [Polish](../properties/polish.md) space.

- A subset $A \subseteq X$ is **analytic** (or a **Suslin set**, class $\boldsymbol{\Sigma}^1_1$) if $A$ is empty or the continuous image of a Polish space (equivalently, of the [Baire space $\mathbb{N}^{\mathbb{N}}$](../spaces/baire-space/index.md)). Equivalently, $A$ is the projection onto $X$ of a closed (or [Borel](g-delta-and-f-sigma-sets.md)) subset of $X \times \mathbb{N}^{\mathbb{N}}$.
- A subset $B \subseteq X$ is **coanalytic** (class $\boldsymbol{\Pi}^1_1$) if its complement $X \setminus B$ is analytic.

## Structure and the projective hierarchy

Every Borel subset of a Polish space is both analytic and coanalytic; conversely, Suslin's theorem states that a subset of a Polish space is Borel if and only if it is both analytic and coanalytic. In any uncountable Polish space there exist analytic sets that are not Borel.

Every analytic set has the [Baire property](meagre-and-nowhere-dense.md) and the perfect set property (it is either countable or contains a homeomorphic copy of the [Cantor set](../spaces/cantor-set/index.md)). Alternating continuous images (projections) and complements starting from $\boldsymbol{\Sigma}^1_1$ and $\boldsymbol{\Pi}^1_1$ produces the **projective hierarchy** $\boldsymbol{\Sigma}^1_n, \boldsymbol{\Pi}^1_n, \boldsymbol{\Delta}^1_n$.
