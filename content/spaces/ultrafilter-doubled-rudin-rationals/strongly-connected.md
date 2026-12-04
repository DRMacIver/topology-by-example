---
value: true
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.stronglyConnectedSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous, and set $c = f(0)$ for $0 \in \mathbb{N}$. For every $n \in \mathbb{N}$, any two open neighbourhoods of $n$ and $0$ meet in $\mathbb{N}$, so $f(n) = c$ because $\mathbb{R}$ is Hausdorff. For every $u \in U$, every open neighbourhood of $(u, 1)$ meets $\mathbb{N}$, so $f(u, 1) = c$ as well. Finally, if $f(u, 0) \neq c = f(u, 1)$ for some $u \in U$, choose disjoint open sets $I, J \subseteq \mathbb{R}$ with $f(u, 0) \in I$ and $c \in J$. Then $V_1 = \{v \in U : (v, 0) \in f^{-1}(I)\}$ is an open neighbourhood of $u$ in $U$, and since $(u, 1) \in f^{-1}(J)$ there is an open neighbourhood $W$ of $u$ in $U$ with $(v, 0) \in f^{-1}(J)$ for all $v \in W \setminus \{u\}$. Because $\mathbb{Q}$ has no isolated points, $U = R \times \mathbb{Q}$ has no isolated points, so $V_1 \cap W$ contains a point $v \neq u$, giving $(v, 0) \in f^{-1}(I) \cap f^{-1}(J)$, a contradiction. Hence $f$ is constant on $X$, and $X$ is strongly connected. $\blacksquare$
