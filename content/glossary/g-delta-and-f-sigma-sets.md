---
name: '$G_\delta$ and $F_\sigma$ sets'
aliases: ['$G_\delta$ set', '$F_\sigma$ set', Borel set, Borel hierarchy]
topics: [basics, metric-and-polish]
summary: Countable intersections of open sets ($G_\delta$), countable unions of closed sets ($F_\sigma$), and the Borel $\sigma$-algebra they generate.
---
## Definition

In a topological space $X$:

- A subset $A \subseteq X$ is a **$G_\delta$ set** if it is the intersection of a countable family of open subsets of $X$.
- A subset $B \subseteq X$ is an **$F_\sigma$ set** if it is the union of a countable family of closed subsets of $X$.

A subset is $G_\delta$ if and only if its complement is $F_\sigma$. Every open set is $G_\delta$ and every closed set is $F_\sigma$. The family of $G_\delta$ sets is closed under finite unions and countable intersections; the family of $F_\sigma$ sets is closed under finite intersections and countable unions.

## Borel sets and topological properties

The **Borel sets** of $X$ are the members of the smallest $\sigma$-algebra containing all open subsets of $X$. Iterating countable unions and intersections across countable ordinals $\alpha < \omega_1$ yields the **Borel hierarchy** ($\boldsymbol{\Sigma}^0_\alpha$ and $\boldsymbol{\Pi}^0_\alpha$), whose first two levels are open ($\boldsymbol{\Sigma}^0_1$), closed ($\boldsymbol{\Pi}^0_1$), $F_\sigma$ ($\boldsymbol{\Sigma}^0_2$), and $G_\delta$ ($\boldsymbol{\Pi}^0_2$).

These classes appear throughout general topology:

- A space is a [$G_\delta$-space](../properties/gdelta-space.md) if every closed set is $G_\delta$, and [perfectly normal](../properties/perfectly-normal.md) if it is [normal](../properties/normal.md) and every closed set is $G_\delta$.
- A space has [$G_\delta$ points](../properties/gdelta-points.md) if every singleton is $G_\delta$, and a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md) if the diagonal $\Delta_X$ is $G_\delta$ in $X \times X$.
- A [metrizable](../properties/metrizable.md) space is [completely metrizable](../properties/completely-metrizable.md) if and only if it is a $G_\delta$ subset of its completion (Alexandroff's theorem), and a [Tychonoff](../properties/tychonoff-space.md) space is [Čech-complete](../properties/cech-complete.md) if and only if it is $G_\delta$ in its [Stone–Čech compactification](stone-cech-compactification.md).
