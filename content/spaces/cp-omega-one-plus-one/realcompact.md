---
value: false
status: lean
lean: TopologyByExample.CpOrdinal.not_realcompactSpace_pointwiseFunctionSpace
---
Let $b_\alpha$ be the indicator function of $[0, \alpha]$ for $\alpha < \omega_1$. These functions form a [closed discrete set](lindelof.md); in particular each $b_\beta$ has a neighbourhood containing no other $b_\alpha$.

*For every continuous $F : C_p([0, \omega_1]) \to \mathbb{R}$, the family $F(b_\alpha)$ is Cauchy as $\alpha \to \omega_1$.* Fix $\varepsilon > 0$. For each $i < \omega_1$, continuity of $F$ gives a finite set $S_i$ of points such that $|F(g) - F(b_i)| < \varepsilon/4$ whenever $g$ agrees with $b_i$ on $S_i$; choose $a(i) \ge i$ above the countable ordinals in $S_i$. For $\beta \ge a(i)$ the continuous function $g = b_i + b_\beta - b_{a(i)}$ agrees with $b_i$ on $[0, a(i)] \cup \{\omega_1\}$, hence on $S_i$, and differs from $b_\beta$ only on the interval $(i, a(i)]$. Choose $i_0 < i_1 < \cdots$ with $i_{n+1} > a(i_n)$, so that the intervals $(i_n, a(i_n)]$ are disjoint, and let $c$ bound all the $a(i_n)$. For $x, y \ge c$, the finite sets $S_x$ and $S_y$ meet only finitely many of these intervals; choose $n$ with $(i_n, a(i_n)]$ disjoint from both. With $i = i_n$, the function $g_x = b_i + b_x - b_{a(i)}$ agrees with $b_i$ on $S_i$ and with $b_x$ on $S_x$, so $F(g_x)$ is within $\varepsilon/4$ of both $F(b_i)$ and $F(b_x)$; likewise for $y$. By the triangle inequality, $|F(b_x) - F(b_y)| < \varepsilon$.

If the space were realcompact, the evaluation map $e$ into $\mathbb{R}^{C(C_p([0, \omega_1]))}$ would be a closed embedding. By the claim, $e(b_\alpha)$ converges as $\alpha \to \omega_1$, so its limit is $e(g)$ for some $g$, and then $b_\alpha \to g$. As the $b_\alpha$ form a closed set, $g = b_\beta$ for some $\beta$, but the neighbourhood of $b_\beta$ isolating it contains no $b_\alpha$ with $\alpha > \beta$. $\blacksquare$
