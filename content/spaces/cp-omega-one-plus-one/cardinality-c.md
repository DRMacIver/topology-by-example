---
value: true
status: lean
lean: TopologyByExample.CpOrdinal.mk_pointwiseFunctionSpace
---
The constant functions show that there are at least $\mathfrak c$ continuous functions.

Let $f$ be a continuous real function on $[0,\omega_1]$. For each $n\in\mathbb N$ there is $\alpha_n<\omega_1$ with $|f(x)-f(\omega_1)|<\frac1{n+1}$ for all $x>\alpha_n$. Since [countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md), there is $\beta<\omega_1$ with $\alpha_n\le\beta$ for all $n$. Then $f(x)=f(\omega_1)$ for all $x>\beta$. So $f$ is determined by $\beta$, by $f(\omega_1)$ and by the restriction of $f$ to the countable set $[0,\beta]$. Hence there are at most $\aleph_1\cdot\mathfrak c\cdot\mathfrak c^{\aleph_0}=\mathfrak c$ continuous functions. $\blacksquare$
