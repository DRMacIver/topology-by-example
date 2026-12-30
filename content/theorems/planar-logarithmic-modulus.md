---
name: 'A logarithmic enlargement of the linear modulus satisfies the Osgood condition'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.not_integrable_logSlope
---
## Statement

For $M>0$ define $\omega(0)=0$ and
$$
 \omega(t)=Mt(1+\log(1/t))\qquad(0<t\le1).
$$
This function is nondecreasing on $[0,1]$, positive on $(0,1]$,
and satisfies
$$
 \int_0^1\frac{dt}{\omega(t)}=\infty.
$$
Thus it is available in the [Osgood criterion](planar-fixed-by-osgood.md)
for fixed points on plane [continua](../properties/continuum-space.md).

## Proof

Positivity follows from $\log(1/t)\ge0$. If $0<x\le y\le1$ then
$\log(y/x)\le y/x-1$, hence
$$
 x(1+\log(1/x))\le y+x\log(1/y)\le y(1+\log(1/y)).
$$
This proves monotonicity, including at zero by positivity.

Put $E(t)=t\omega(t)$ and $r_i=3^{-i}$. Then
$$
 \frac{r_i^2}{E(r_i)}
 =\frac{1}{M(1+i\log3)}
 \ge\frac{1}{M(1+\log3)(i+1)}.
$$
The harmonic series diverges. By
[condensation](planar-error-condensation.md), so does the
integral of $t/E(t)=1/\omega(t)$. $\blacksquare$
