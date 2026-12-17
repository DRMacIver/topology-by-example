---
value: true
status: lean
lean: TopologyByExample.FuzzySlalom.seqCompactSpace
---
Given a sequence $(u_k)$ in $X$, pass first to a subsequence $(v_k)$ whose base restrictions
$v_k|_{\mathbb{N} \times \mathbb{N}}$ converge in the metrizable cube
$[0, 1]^{\mathbb{N} \times \mathbb{N}}$ to some $b$. For any $\varepsilon > 0$, we inductively
extract a subsequence along which every $\alpha < \kappa$ has oscillation
$\limsup_k v_k(\alpha) - \liminf_k v_k(\alpha) < \varepsilon$: if any $\alpha$ still oscillates by
at least $\varepsilon$, let $\alpha_0$ be the least such index and pass to a subsequence converging
at $\alpha_0$ to its $\liminf$ $L_0$. Since $L_0 < b_*(\alpha_0)$, for every $\gamma > \alpha_0$
the finite head of $A_{\alpha_0}$ where $A_{\alpha_0}(n) \not\subseteq A_\gamma(n)$ eventually
stays strictly above $L_0$, forcing $v_k(\gamma) \le v_k(\alpha_0)$ eventually and hence
$\limsup_k v_k(\gamma) \le L_0$. Thus every step lowers the uniform upper bound on oscillating
$\limsup$ values by $\varepsilon$, terminating in at most $\lceil 1/\varepsilon \rceil$ steps.
Diagonalizing over $\varepsilon = 1/(m + 1)$ gives a subsequence converging in every coordinate,
hence in the closed subspace $X$. $\blacksquare$
