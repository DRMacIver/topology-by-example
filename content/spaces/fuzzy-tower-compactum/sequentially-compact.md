---
value: true
status: lean
lean: TopologyByExample.FuzzyTower.seqCompactSpace
---
Given a sequence $(u_k)$ in $X$, pass first to a subsequence $(v_k)$ whose base restrictions
$v_k|_{\mathbb{N}}$ converge in the metrizable cube $[0, 1]^{\mathbb{N}}$ to some $b$. For any
$\varepsilon > 0$, we inductively extract a subsequence along which every coordinate
$\alpha < \omega_1$ has oscillation $\limsup_k v_k(\alpha) - \liminf_k v_k(\alpha) < \varepsilon$:
at each step, if any $\alpha$ still oscillates by at least $\varepsilon$, pick the least such
$\alpha_0$ and pass to a subsequence converging at $\alpha_0$ to its $\liminf$ $L_0$. For every
$\beta \ge \alpha_0$, the finite difference $T_\beta \setminus T_{\alpha_0}$ gives
$\limsup_k v_k(\beta) \le \max(\sup_{n \in T_\beta} b(n), L_0)$ while
$\sup_{n \in T_\beta} b(n) \le \liminf_k v_k(\beta)$, so any $\beta$ still oscillating by at least
$\varepsilon$ has its $\limsup$ dropped to at most $L_0$, decreasing the uniform upper bound on bad
$\limsup$ values by $\varepsilon$ per step. After at most $\lceil 1/\varepsilon \rceil$ steps no
bad coordinates remain. Diagonalizing over $\varepsilon = 1/(m + 1)$ yields a subsequence
converging in every coordinate, hence in the closed subspace $X$. $\blacksquare$
