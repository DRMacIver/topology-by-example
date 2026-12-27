---
name: 'Convergence to a cycle'
status: lean
lean: TopologyByExample.exists_attracting_cycle_of_mem_interior_mandelbrotSet
order: 6
---
## Statement

For every $c\in U$ there are integers $p>0$, $j\ge0$ and $z\in\mathbb C$ with
$$
f_c^p(z)=z,\qquad |(f_c^p)'(z)|<1,\qquad
\lim_{n\to\infty} f_c^{pn+j}(0)=z.
$$

## Proof

Take an [attracting cycle](attraction.md) of period $p$. The critical point
theorem for immediate attracting basins puts the unique finite critical point in
the basin of this cycle. Some iterate $j$ therefore enters a neighbourhood of a
cycle point $z$ on which the first return $f_c^p$ is a contraction into that
neighbourhood. Its successive iterates converge to $z$. $\blacksquare$
