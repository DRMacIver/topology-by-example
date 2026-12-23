---
value: true
status: lean
lean: instance
---
The proof works for each of the ideals $I$ in the [definition](index.md). Suppose that $(t_k)$ converges to $s$ and that $t_k\ne s$ for infinitely many $k$. Almost all terms lie in the open set $\operatorname{cone}(s)$. So after passing to a subsequence we may assume that $t_k\in\operatorname{cone}(s\frown n_k)$ with $n_k\in N$ for all $k$. For each $J\in I$ almost all $t_k$ lie in $\operatorname{star}(s,J)$, and hence $n_k\notin J$ for almost all $k$.

As $I$ contains the finite sets, each value occurs only finitely often among the $n_k$. So $\{n_k:k\in\mathbb N\}$ is infinite, and by (T) it contains an infinite set $J\in I$. Then $n_k\in J$ for infinitely many $k$, a contradiction. $\blacksquare$
