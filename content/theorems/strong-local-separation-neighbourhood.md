---
name: Moving one of two distinguishable points without disjoint neighbourhoods
kind: general
concerns:
  properties: [r0, strongly-locally-homogeneous, r1]
status: lean
lean: TopologyByExample.StrongLocalSeparation.class_mem_nhds
---
## Statement

Let $X$ be [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and [R₀](../properties/r0.md). For $x\in X$ let $R(x)$ consist of the points
that have no disjoint open neighbourhoods with $x$.
If $y\in R(x)$ is [topologically distinguishable](../properties/r1.md)
from $x$, then $R(x)$ is a neighbourhood of $y$.

## Proof

There is an open neighbourhood of $y$ missing $x$. Otherwise
$y\in\overline{\{x\}}$, so $x\in\overline{\{y\}}$ by the R₀ axiom and
the two points have the same open neighbourhoods.

By strong local homogeneity this neighbourhood contains an open
neighbourhood $U$ of $y$ such that homeomorphisms fixing $X\setminus U$
pointwise can send $y$ to any point of $U$. Each of them fixes $x$.
Disjoint open neighbourhoods of $x$ and the image of $y$ would pull
back to disjoint open neighbourhoods of $x$ and $y$.
Thus $U\subseteq R(x)$. $\blacksquare$
