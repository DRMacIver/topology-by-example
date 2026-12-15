---
value: true
status: lean
lean: instance
---
Let $f : X \to \mathbb{R}$ be continuous. Every neighbourhood of $e(A, n)$ contains $v(A, n)$ and $v(A, n + 1)$, so $f(v(A, n))$ and $f(v(A, n + 1))$ lie in every neighbourhood of $f(e(A, n))$ in $\mathbb{R}$ and hence equal it. Thus $f$ is constant on each arm, with value $c_A$ say. Given $\varepsilon > 0$, continuity at the apex gives $N$ with $|f(x) - f(\text{apex})| < \varepsilon$ on $T_N$, and $T_N$ meets every arm, so $|c_A - f(\text{apex})| < \varepsilon$ for all $A$. Hence $c_A = f(\text{apex})$ for every $A$ and $f$ is constant. $\blacksquare$
