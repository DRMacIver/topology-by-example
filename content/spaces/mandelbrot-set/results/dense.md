---
name: 'Density of hyperbolicity'
status: lean
lean: TopologyByExample.dense_quadratic_attracting_or_escape
order: 7
---
## Statement

The following set is dense in the complex plane. It consists of the parameters
$c$ for which either there are $p>0$ and $z\in\mathbb C$ with
$f_c^p(z)=z$ and $|(f_c^p)'(z)|<1$, or $|f_c^n(0)|\to\infty$.

## Proof

Every point of the [interior](../../mandelbrot-interior/results/attraction.md) has
an attracting periodic orbit. Every point of the exterior escapes to infinity
by the growth estimates in the [escape test](escape-test.md).
The union is dense because the boundary of the closed set $M$ has empty interior. $\blacksquare$
