---
value: true
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals.stronglyConnectedSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous, and set $c = f(0)$ for $0 \in \mathbb{N}$. For every $n \in \mathbb{N}$, any two open neighbourhoods of $n$ and $0$ meet in $\mathbb{N}$, so $f(n) = c$ because $\mathbb{R}$ is Hausdorff. For every $q \in \mathbb{Q}$, every open neighbourhood of $(q, 1)$ meets $\mathbb{N}$, so $f(q, 1) = c$ as well. Finally, if $f(q, 0) \neq c = f(q, 1)$ for some $q \in \mathbb{Q}$, choose disjoint open sets $I, J \subseteq \mathbb{R}$ with $f(q, 0) \in I$ and $c \in J$. Then $V_1 = \{r \in \mathbb{Q} : (r, 0) \in f^{-1}(I)\}$ is an open neighbourhood of $q$ in $\mathbb{Q}$, and since $(q, 1) \in f^{-1}(J)$ there is an open neighbourhood $W$ of $q$ in $\mathbb{Q}$ with $(r, 0) \in f^{-1}(J)$ for all $r \in W \setminus \{q\}$. Because $q$ is not isolated in $\mathbb{Q}$, the open neighbourhood $V_1 \cap W$ contains a point $r \neq q$, giving $(r, 0) \in f^{-1}(I) \cap f^{-1}(J)$, a contradiction. Hence $f$ is constant on $X$, and $X$ is strongly connected. $\blacksquare$
