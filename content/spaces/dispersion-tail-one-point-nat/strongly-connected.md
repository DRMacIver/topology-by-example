---
value: true
status: lean
lean: TopologyByExample.DispersionTailOnePointNat.stronglyConnectedSpace
---
Let $f : X \to \mathbb{R}$ be continuous. We show that $f(x) = f(p)$ for every $x \in X$.

For any $r \in R$ and $n \in \mathbb{N}$, every open neighbourhood of $p$ contains $(r, n)$, so $p \in \overline{\{(r, n)\}}$. Since $\mathbb{R}$ is Hausdorff and $f$ is continuous, $f(r, n) = f(p)$.

Now let $r \in R$. For every open neighbourhood $U$ of $\ell(r)$ in $X$, condition (1) yields $m \in \mathbb{N}$ such that $(r, k) \in U$ for all $k \ge m$. Hence the sequence $((r, k))_{k \in \mathbb{N}}$ converges to $\ell(r)$ in $X$. Because $f(r, k) = f(p)$ for all $k$, continuity of $f$ into the Hausdorff space $\mathbb{R}$ gives $f(\ell(r)) = f(p)$. Therefore $f$ is constant, so $X$ is strongly connected. $\blacksquare$
