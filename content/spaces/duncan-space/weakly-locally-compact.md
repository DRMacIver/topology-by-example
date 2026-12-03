---
value: false
status: lean
lean: TopologyByExample.DuncanSpace.not_weaklyLocallyCompactSpace
---
Let $C \subseteq X$ be compact and let $x \in X$. For each $n \in \mathbb{N}$, the $n$-th
coordinate projection $z \mapsto z_n$ from $X$ to the discrete space $\mathbb{N}$ is
continuous, so the image of $C$ is finite; choose an upper bound $b_n \in \mathbb{N}$ for it.

For each $n \in \mathbb{N}$, form a strictly increasing sequence $y^{(n)}$ from $x$ by
deleting the $b_n + 1$ consecutive terms $x_n, x_{n+1}, \dots, x_{n + b_n}$. Because $x$ is
strictly increasing with positive integer terms, $x_k \ge k + 1$ for every $k$, so
$$y^{(n)}_n = x_{n + b_n + 1} \ge n + b_n + 2 > b_n,$$
which forces $y^{(n)} \notin C$. Deleting finitely many terms
[preserves asymptotic density](results/finite-changes.md), so $y^{(n)} \in X$ with
$\delta(y^{(n)}) = \delta(x)$. Since $y^{(n)}$ agrees with $x$ on all indices $i < n$, we
have $d(x, y^{(n)}) \le 1/(n + 1) \to 0$, so $y^{(n)} \to x$. Hence $C$ cannot be a
neighbourhood of $x$. $\blacksquare$
