---
value: false
status: lean
lean: TopologyByExample.Gao.not_countablyMetacompactSpace
---
The open sets $X \setminus K_n$ ($n \in \mathbb{Z}$) form a countable open cover of $X$. Suppose this cover had a point-finite open refinement $\mathcal{V}$. Since $\mathcal{V}$ covers $X$ and is point-finite, there is a nonempty finite set $V_1, \dots, V_r$ of members of $\mathcal{V}$ containing the zero word $z_0$. For each integer $m \le 0$, we have $z_m \in T_{z_0} = \overline{\{z_0\}}$ by the [characterisation of point closures](results/point-closures.md), so every open neighbourhood of $z_m$ contains $z_0$. Consequently every $z_m$ ($m \le 0$) belongs to $V_1 \cup \dots \cup V_r$. Because $\mathcal{V}$ refines $\{X \setminus K_n : n \in \mathbb{Z}\}$, each $V_i$ is contained in some $X \setminus K_{n_i}$, so every word in $V_1 \cup \dots \cup V_r$ has length strictly greater than $\min(n_1, \dots, n_r)$. This contradicts that $z_m \in V_1 \cup \dots \cup V_r$ for arbitrarily small $m \le 0$. $\blacksquare$
