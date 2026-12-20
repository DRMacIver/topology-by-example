---
name: A compact obstruction to compact generation of pointwise convergence
kind: general
concerns: {properties: [t2, metrizable, compact, scattered, k2-space]}
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.scattered_compact_of_interpolation
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and $Y$
[metrizable](../properties/metrizable.md). Suppose there are distinct
$a,b\in Y$ such that for every finite $F\subseteq X$ and every
compact $B\subseteq X$ disjoint from $F$, some continuous map $X\to Y$
takes value $a$ on $F$ and $b$ on $B$.

If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [compactly generated](../properties/k2-space.md), every
[compact](../properties/compact.md) subspace of $X$ is
[scattered](../properties/scattered.md).

## Proof

Suppose a compact $K\subseteq X$ is not scattered. There is a continuous
surjection $q\colon K\to[0,1]$ by projecting a
[Hilbert cube image](nonscattered-compactum-hilbert-cube-image.md)
onto one coordinate. Let $\lambda$ denote Lebesgue measure and put
$$
A=\{g\in C_p(K,Y):\lambda(q(\{x:g(x)\ne b\}))\le 1/2\}.
$$
The [support argument](measure-obstruction-pointwise-functions.md) shows that $A$ is sequentially closed.
Indeed each point of the indicated image for a pointwise limit belongs
to the corresponding images eventually. All these images are measurable,
since $\{x:g(x)\ne b\}$ is a countable union of compact sets, obtained
by requiring distance at least $1/n$ from $b$ for $n\ge 1$. Fatou's
lemma applied to their indicators gives the bound at the limit.

Write $R$ for restriction to $K$. For each continuous map $p$ from a
compact Hausdorff space into $C_p(X,Y)$, the image of $R\circ p$ is
[Fréchet–Urysohn](compact-subsets-pointwise-sigma-compact.md), since
$K$ is compact. Its intersection with $A$ is relatively closed. Thus
$p^{-1}(R^{-1}(A))$ is closed. Compact generation makes $R^{-1}(A)$ closed.

The constant function $a$ lies outside $R^{-1}(A)$, since $q$ is onto.
Yet given any finite $F\subseteq X$, take an open set $U\subseteq[0,1]$
of measure less than $1/2$ containing $q(F\cap K)$. Prescribe $a$ on
$F$ and $b$ on the compact set $K\setminus q^{-1}(U)$. The resulting
map belongs to $R^{-1}(A)$ and agrees with the constant on $F$. This
contradicts closedness. $\blacksquare$
