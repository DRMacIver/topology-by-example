---
value: false
status: lean
lean: TopologyByExample.Gao.not_fullyT4Space
---
Consider the open cover $\{X \setminus K_n : n \in \mathbb{Z}\}$ of $X$. For every integer $m \le 0$, we have $z_m \in T_{z_0} = \overline{\{z_0\}}$ by the [characterisation of point closures](results/point-closures.md), so every open set containing $z_m$ also contains $z_0$. Therefore, in any open cover $\mathcal{V}$ of $X$, the union of all members of $\mathcal{V}$ containing $z_0$ contains every zero word $z_m$ ($m \le 0$). Because the lengths of the words $z_m$ are unbounded below, this union cannot be contained in any single set $X \setminus K_n$. Hence $\{X \setminus K_n : n \in \mathbb{Z}\}$ has no open point-star refinement, so $X$ is not [fully T₄](../../properties/fully-t4.md). $\blacksquare$
