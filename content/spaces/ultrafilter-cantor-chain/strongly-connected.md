---
value: true
status: lean
lean: TopologyByExample.UltrafilterCantorChain.stronglyConnectedSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous. We show that $f(x) = f(0)$ for every $x \in X$.

*Points of $\mathbb{N}$ and $\infty$.* For any $k \in \mathbb{N}$, every open neighbourhood of $k$ and every open neighbourhood of $0$ meet $\mathbb{N}$ in members of $\mathcal{F}$, which intersect; since $\mathbb{R}$ is Hausdorff, $f(k) = f(0)$. For $\infty$, every open neighbourhood meets $\mathbb{N}$ in a cofinite set, which belongs to the free ultrafilter $\mathcal{F}$ and therefore meets every open neighbourhood of $0$; hence $f(\infty) = f(0)$.

*Layer $0$ and layer $1$.* For any $c \in C$, every open neighbourhood of $\ell_{0, c}$ meets $\mathbb{N}$ in a member of $\mathcal{F}$ by condition 4, so it intersects every open neighbourhood of $0$; hence $f(\ell_{0, c}) = f(0)$. For $\ell_{1, c}$, let $U$ be an open neighbourhood of $\ell_{1, c}$ and $V$ an open neighbourhood of $\ell_{0, c}$. Condition 4 gives an open neighbourhood $W \subseteq C$ of $c$ such that $\ell_{1, c'} \in V$ for every $c' \in W \setminus \{c\}$, while $\{c' \in C : \ell_{1, c'} \in U\}$ is an open neighbourhood of $c$ in $C$. Since $C$ has no isolated points, their intersection contains some $c' \ne c$, giving $\ell_{1, c'} \in U \cap V$; hence $f(\ell_{1, c}) = f(\ell_{0, c}) = f(0)$.

*Higher layers.* Fix $n \in \mathbb{N}$ and $c \in C$. Condition 5 and the absence of isolated points in $C$ show by the same punctured-neighbourhood argument that every open neighbourhood of $\ell_{2n+2, c}$ meets every open neighbourhood of $\ell_{2n+1, c}$ on layer $2n + 1$, and meets every open neighbourhood of $\ell_{2n+3, c}$ on layer $2n + 3$. Hence $f(\ell_{2n+2, c}) = f(\ell_{2n+1, c})$ and $f(\ell_{2n+3, c}) = f(\ell_{2n+2, c})$.

By induction on $m$, $f(\ell_{m, c}) = f(0)$ for every $m \in \mathbb{N}$ and $c \in C$. Therefore $f$ is constant, so $X$ is strongly connected. $\blacksquare$
