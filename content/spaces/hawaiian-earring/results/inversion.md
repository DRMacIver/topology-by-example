---
name: Inversion straightens the circles
status: lean
lean: TopologyByExample.Earring.inversion_fst
order: 2
---
## Statement

Let $\iota(x, y) = (x, y)/(x^2 + y^2)$ for $(x, y) \ne o$ be inversion in the unit circle. If
$q \ne o$ lies on $C_n$, then the first coordinate of $\iota(q)$ is $(n + 1)/2$.

## Proof

Write $q = (x, y)$. Since $q \in C_n$, $x^2 + y^2 = 2 r_n x$, and $x^2 + y^2 \ne 0$ since $q \ne o$;
so $x \ne 0$. The first coordinate of $\iota(q)$ is
$$\frac{x}{x^2 + y^2} = \frac{x}{2 r_n x} = \frac{1}{2 r_n} = \frac{n + 1}{2}. \qquad \blacksquare$$
