---
value: true
status: lean
lean: instance
---
Let $x \ne y$ in $[-1, 1]$. We construct a regular open neighbourhood $U$ of $x$ omitting $y$ by finding a closed set $F \supseteq U$ whose Euclidean interior lies in $U$; since every open set is Euclidean-open, this forces $\operatorname{int}(\overline{U}) \subseteq \operatorname{int}_E(F) \subseteq U$.

*Case $x = 0$.* Choose $N \in \mathbb{N}$ with $p_N < \min(|y|, 1)$ and set $\eta = \frac{5}{6} p_N$. Then $U = (-\eta, \eta)$ is open (any $m_n \in U$ has $n > N$, hence $p_n < m_n < \eta$) and $F = [-\eta, \eta]$ is closed (any $m_n \notin F$ has $n \le N$, hence $p_n \ge p_N > \eta$), with $\operatorname{int}_E(F) = U$ and $y \notin U$.

*Case $x = m_n$.* Choose $\varepsilon, \delta \in (0, p_n / 4]$ small enough that $U = (m_n - \varepsilon, m_n + \varepsilon) \cup (p_n, p_n + \delta)$ omits $y$. Then $U$ is open (it contains no $m_k$ for $k \ne n$) and $F = [m_n - \varepsilon, m_n + \varepsilon] \cup [p_n, p_n + \delta]$ is closed (it omits a neighbourhood of every $p_k$ for $k \ne n$ and contains $m_n$), with $\operatorname{int}_E(F) = U$.

*Case $x \notin \{0\} \cup \{m_n : n \in \mathbb{N}\}$.* Choose $r > 0$ small enough that $K = [x - r, x + r] \cap [-1, 1]$ omits $y$, $0$ and every $m_n$, contains at most one $p_n$, and satisfies $x + r < 1$ if $x < 1$ and $-1 < x - r$ if $-1 < x$. Then $U = (x - r, x + r) \cap [-1, 1]$ is open and $F = K \cup \{m_n : p_n \in K\}$ is closed, adding at most one isolated point outside $K$, so $\operatorname{int}_E(F) \subseteq U$. $\blacksquare$
