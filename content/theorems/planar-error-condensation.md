---
name: 'Condensation of the integral test for distance errors'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.integral_iff_sum
---
## Statement

Let $E:(0,1]\to(0,\infty)$ be nondecreasing. Set $r_i=3^{-i}$
for $i\ge0$. Then
$$
 \int_0^1 \frac{t}{E(t)}\,dt<\infty
 \quad\Longleftrightarrow\quad
 \sum_{i\ge0}\frac{r_i^2}{E(r_i)}<\infty.
$$
This relates the [series criterion](planar-fixed-by-error-series.md)
and the [integral criterion](planar-fixed-by-error-integral.md)
for self-maps of plane [continua](../properties/continuum-space.md).

## Proof

The integrand is measurable by monotonicity of $E$. For
$r_{i+1}<t\le r_i$ it lies between $r_{i+1}/E(r_i)$ and
$r_i/E(r_{i+1})$. The interval has length $2r_{i+1}=2r_i/3$,
so
$$
 \frac{2}{9}\frac{r_i^2}{E(r_i)}
 \le \int_{r_{i+1}}^{r_i}\frac{t}{E(t)}\,dt
 \le 6\frac{r_{i+1}^2}{E(r_{i+1})}.
$$
The intervals partition $(0,1]$. Summing the two inequalities
gives the equivalence. $\blacksquare$
