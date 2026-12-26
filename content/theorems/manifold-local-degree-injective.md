---
name: Injectivity on top homology from a single open set
kind: general
concerns: {properties: [topological-manifold, connected, t1]}
status: lean
lean: TopologyByExample.HomeomorphicOver.injective_top
---
## Statement

Let $X$ be a nonempty connected Hausdorff space locally homeomorphic
to $\mathbb R^d$ with $d\ge 2$, and let $Y$ be $T_1$. Suppose
$p:X\to Y$ is continuous and $p^{-1}(U)\to U$ is a homeomorphism
for some nonempty open $U\subseteq Y$. Then for every field $F$,
$$
p_*:H_d(X;F)\longrightarrow H_d(Y;F)
$$
is injective.

## Proof

Take $y\in U$ and let $x$ be its unique preimage. Cover $Y$ by $U$
and $Y\setminus\{y\}$, and take the inverse images as an open cover of
$X$. Over $U$ and over the intersection the map is a homeomorphism.
On the second set it induces an injection in degree $d$, because
$H_d(X\setminus\{x\};F)$ [vanishes](manifold-punctured-top.md).
The [Mayer–Vietoris comparison](mayer-vietoris-injective.md)
now gives the conclusion. $\blacksquare$
