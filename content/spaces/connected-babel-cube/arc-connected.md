---
value: true
status: lean
lean: TopologyByExample.ConnectedBabelCube.arcConnectedSpace
---
Let $R$ be the set of factors homeomorphic to indiscrete spaces with at least two points. It is
infinite, as it contains one such space of each size, so the product $\prod_{X \in R} X$ has
at least $\mathfrak{c}$ points. Write points of $\mathcal{C}$ as pairs $(u, v)$ with $u$ the
coordinates in $R$ and $v$ the others.

Let $x = (u_0, v_0)$ and $y = (u_1, v_1)$ be distinct. Since $\mathcal{C}$ is
[path connected](path-connected.md) there is a path $p$ from $x$ to $y$; let $p_2$ be its
coordinates outside $R$. Remove $u_0$ and $u_1$ from $\prod_{X \in R} X$; what is left still has
at least $\mathfrak{c}$ points, so there is an injection $e$ of $[0,1]$ into it. Let $g(0) = u_0$,
$g(1) = u_1$ and $g(t) = e(t)$ for $0 < t < 1$. Define $\gamma(t) = (g(t), p_2(t))$. Each
coordinate of $\gamma$ in $R$ is a map into an indiscrete space, hence continuous, and the others
are coordinates of $p$, so $\gamma$ is continuous; it runs from $x$ to $y$.

It is injective: $g$ takes distinct values at distinct interior points, and these differ from
$u_0$ and $u_1$, so $\gamma(s) = \gamma(t)$ with $s \neq t$ forces $\{s, t\} = \{0, 1\}$, which is
impossible as $x \neq y$. $\blacksquare$
