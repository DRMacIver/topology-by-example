---
name: Closed neighbourhoods in spaces with three layers
kind: general
concerns:
  properties: [regular, urysohn]
status: lean
lean: TopologyByExample.ThreeLayers.closed_neighbourhoods
---
## Statement

Let $L$, $A$ and $B$ be subsets of a space $Z$, and let $X=\Lambda_Z(L;A,B)$ be the [space with three layers](../glossary/three-layers.md). Suppose that $L\subseteq\overline A\cap\overline B$, and let $z\in\overline L$.

1. If $z\in A\cup B$, then $X$ is not [regular](../properties/regular.md).
2. If $z\in A\cap B$, then $X$ is not [Urysohn](../properties/urysohn.md).

## Proof

Let $U$ be an open set in $Z$. We show that $U\cap L$ gives points in the closure of $U_0$ and of $U_1$. Let $y\in U\cap L$, and let $V\subseteq Z$ be an open neighbourhood of $y$. Since $y\in\overline A$, there is a point $a\in A\cap U\cap V$. The point $(a,0)$ belongs to $U_0$ and to $V_0\cup V_1\cup V_\ell$. So $(y,\ell)\in\overline{U_0}$. In the same way $(y,\ell)\in\overline{U_1}$.

*1.* Let $z\in A$. The proof for $z\in B$ is the same. The upper layer that contains $(z,0)$ is an open neighbourhood of $(z,0)$. Every neighbourhood of $(z,0)$ contains a set $U_0$ with $U\ni z$ open. As $z\in\overline L$, there is a point $y\in U\cap L$, and $(y,\ell)\in\overline{U_0}$. So the upper layer contains no closed neighbourhood of $(z,0)$.

*2.* Let $U_0$ and $V_1$ be basic neighbourhoods of $(z,0)$ and $(z,1)$. As $z\in\overline L$, there is a point $y\in U\cap V\cap L$. Then $(y,\ell)\in\overline{U_0}\cap\overline{V_1}$. So the two points have no disjoint closed neighbourhoods. $\blacksquare$
