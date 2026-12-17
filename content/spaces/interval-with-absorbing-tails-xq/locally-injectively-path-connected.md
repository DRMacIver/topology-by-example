---
value: true
status: lean
lean: instance
---
Let $U$ be an open neighbourhood of $x \in [-1, 1]$. We find an open injectively path connected neighbourhood $V$ of $x$ with $V \subseteq U$.

*Case $x = 0$.* Choose $N \in \mathbb{N}$ such that $\eta = \frac{5}{6} p_N$ satisfies $V = (-\eta, \eta) \subseteq U$. Then $V$ is open and convex in $[-1, 1]$, so straight Euclidean segments make $V$ injectively path connected.

*Case $x \notin \{0\} \cup \{m_n : n \in \mathbb{N}\}$.* Choose $r > 0$ so that $V = (x - r, x + r) \cap [-1, 1] \subseteq U$ avoids every $m_n$. Then $V$ is open and convex, hence injectively path connected.

*Case $x = m_n$.* Choose $\varepsilon, \delta \in (0, p_n / 4]$ so that $V = (m_n - \varepsilon, m_n + \varepsilon) \cup (p_n, p_n + \delta) \subseteq U$. Then $V$ is open. Each of the two subintervals is convex and therefore injectively path connected by straight segments. To join $u \in (p_n, p_n + \delta)$ to $m_n$, define $\gamma : I \to V$ by $\gamma(t) = p_n + (1 - t)(u - p_n)$ for $t < 1$ and $\gamma(1) = m_n$; $\gamma$ is injective, Euclidean-continuous on $[0, 1)$, and continuous at $1$ because every open neighbourhood of $m_n$ contains some right tail $(p_n, p_n + \delta')$. Concatenating $\gamma$ with a straight segment in $(m_n - \varepsilon, m_n + \varepsilon)$ joins $u$ to any other point of $(m_n - \varepsilon, m_n + \varepsilon)$ injectively; reversing joins the opposite direction. $\blacksquare$
