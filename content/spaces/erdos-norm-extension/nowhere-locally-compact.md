---
value: true
status: lean
lean: TopologyByExample.ErdosNormExtension.nowhereLocallyCompactSpace
---

First, $E_d$ is nowhere locally compact. Suppose that a compact set
$K \subseteq E_d$ contains all points of $E_d$ within distance $\varepsilon$ of a
point $y$. The truncations of $y$ converge to $y$, so there is a point
$x \in E_d$ with $\lVert x - y \rVert < \varepsilon / 2$ and $x_n = 0$ for all
$n \ge N$. Choose $m$ with $2^{-m} < \varepsilon / 2$. The points
$x + 2^{-m} e_{N + k}$, $k \in \mathbb N$, where the $e_n$ are the unit vectors,
belong to $E_d$, lie within $\varepsilon$ of $y$, and hence lie in $K$. But their
mutual distances are at least $2^{-m}$, which is impossible in a compact set.

Now suppose that a compact set $K \subseteq Y$ has non-empty interior. The point
$p$ is not isolated, since $g(e_k) \to p$ in
$\mathbb R^{\mathbb N} \times \mathbb R$: every coordinate of $e_k$ is eventually
$0$, and $\lVert e_k \rVert = 1$. So the interior of $K$ contains a point
$q \ne p$. Choose a closed neighbourhood $F$ of $q$ missing $p$. Then $K \cap F$
is a compact subset of $g[E_d] = Y \setminus \{p\}$ with $q$ in its interior.
Since $g[E_d]$ is homeomorphic to $E_d$, this is impossible. $\blacksquare$
