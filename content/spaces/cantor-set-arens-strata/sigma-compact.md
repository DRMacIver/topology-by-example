---
value: false
status: lean
lean: TopologyByExample.ArensCantor.not_sigmaCompactSpace
---
Let $K$ be a compact subset of the space. We show that $K$ has empty interior in $X$. Suppose that $K$ contains a nonempty open set $U$ of $X$. By density there is $y\in U$ with $r(y)=e$. The set $r^{-1}(e)$ is open, so $K\setminus r^{-1}(e)$ is compact. This set is also compact in $X$, hence closed in $X$, and it does not contain $y$. So
$U\setminus(K\setminus r^{-1}(e))$ is an open neighbourhood of $y$ in $X$. By density it contains a point $z$ with $r(z)=o$. But $z\in U\subseteq K$ and $z\notin r^{-1}(e)$, a contradiction.

Suppose that the space is the union of compact sets $K_0,K_1,\dots$. These are compact in $X$, hence closed in $X$, and they have empty interior in $X$. This contradicts the Baire category theorem for the compact metrizable space $X$. $\blacksquare$
