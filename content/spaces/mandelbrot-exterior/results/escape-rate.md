---
name: 'The radius and the rate of escape'
status: lean
lean: TopologyByExample.quadraticPotential_mandelbrotExteriorMap
order: 2
---
## Statement

For $|w|>1$ and $c=\Phi(w)$,
$$
2\lim_{n\to\infty}2^{-n}\log\max(1,|f_c^n(0)|)=\log |w|.
$$

## Proof

In the [exterior coordinate](chart.md), $B_c(c)=w$. After $n-1$ further iterates,
$B_c(f_c^n(0))=w^{2^{n-1}}$. As the orbit tends to infinity the difference
between $\log|B_c(f_c^n(0))|$ and $\log|f_c^n(0)|$ tends to zero by the
normalisation of $B_c$. Divide by $2^{n-1}$ and pass to the limit. $\blacksquare$
