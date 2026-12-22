---
name: Strict specialisations in strongly locally homogeneous spaces
kind: general
concerns: {properties: [strongly-locally-homogeneous, r0, c-space]}
status: lean
lean: TopologyByExample.StrongLocalCones.upper_neighbourhood
---
## Statement

Let $X$ be [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
Write $a\le b$ if $a\in\overline{\{b\}}$, and $a<b$ if also $b\not\le a$.
The principal upper set $\uparrow a$ consists of the $b$ with $a\le b$.

Suppose $x<z$ for some $z\in X$. In every open neighbourhood $U$ of $x$
there is a $y<x$ such that $\uparrow y$ is a neighbourhood of $x$.

## Proof

Choose a basic open set $V$ about $x$ inside $U$ on which the
homeomorphisms fixing $X\setminus V$ act transitively. Since $x\le z$,
every open neighbourhood of $x$ contains $z$. Take such a homeomorphism
$h$ with $h(z)=x$. It preserves $V$ and the specialisation preorder,
so $y=h(x)$ belongs to $V$ and satisfies $y<x$.

Now $x\notin\overline{\{y\}}$. Choose a second basic open set $W$
about $x$ disjoint from this closure. For each $w\in W$ a homeomorphism
fixing $X\setminus W$ takes $x$ to $w$. It fixes $y$, so $y<w$.
Thus $W\subseteq \uparrow y$. $\blacksquare$
