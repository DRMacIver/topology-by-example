---
value: false
status: lean
lean: TopologyByExample.DyadicL2Group.not_zeroDimensional
---
We show that no clopen set $U$ with $0 \in U$ lies inside the open unit ball $B(0, 1)$; then the clopen sets do not form a base at $0$. Suppose $U$ is such a set. Write $e_n$ for the sequence with $1$ in place $n$ and $0$ elsewhere.

Define $x^{(0)} = 0$ and, given $x^{(n)} \in U$ with all coordinates from place $n$ on equal to $0$, let $k_n \ge 0$ be the largest integer with $x^{(n)} + k_n 2^{-n} e_n \in U$, and put $x^{(n+1)} = x^{(n)} + k_n 2^{-n} e_n$. The integer $k_n$ exists because $k = 0$ is allowed and $U \subseteq B(0, 1)$ bounds $k$. By the choice of $k_n$, the point $y^{(n)} = x^{(n+1)} + 2^{-n} e_n$ of $G$ is not in $U$.

The coordinates of $x^{(n)}$ stabilise, giving a sequence $x$ with $x_n = k_n 2^{-n}$. Each $x^{(n)}$ has norm less than $1$, so every finite sum $\sum_{i<n} x_i^2$ is less than $1$; hence $x \in \ell^2$, $x \in G$, and $\|x - x^{(n)}\|^2 = \sum_{i \ge n} x_i^2 \to 0$. Since $U$ is closed, $x \in U$. Since $U$ is open, some ball $B(x, \varepsilon)$ lies in $U$. But
$$\|y^{(n)} - x\| \le 2^{-n} + \|x^{(n+1)} - x\| \to 0,$$
so $y^{(n)} \in B(x, \varepsilon) \subseteq U$ for large $n$, a contradiction. $\blacksquare$
