---
name: The dimension of the half-cylinder remainder over a cube
kind: general
concerns: {properties: [finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.HalfCylinder.dimension_cube
---
## Statement

Let $I=[0,1]$, $n\ge 0$ and $H(I^n)=[0,\infty)\times I^n$.
Its [Stone–Čech remainder](../glossary/stone-cech-compactification.md)
$R(I^n)=\beta H(I^n)\setminus H(I^n)$ has
[covering dimension](../properties/finite-dimensional.md) exactly $n+1$.

## Proof

The map $t\mapsto 1/(1+e^{-t})$ embeds the half-line in $I$.
Thus the separable metrizable space $H(I^n)$ embeds in $I^{n+1}$
and has dimension at most $n+1$ by the
[cube bound](covering-dimension-cube-product.md) with a
one-point second factor. The cylinder is normal by metrizability.
The bound passes to its
[Stone–Čech compactification](stone-cech-covering-dimension.md)
and then to the [closed subspace](closed-subspace-covering-dimension.md)
$R(I^n)$, which is [compact](half-cylinder-compact.md).

For the lower bound, fold the half-line onto $I$ repeatedly by
$$
p(t,x)=\left(\frac{1-\cos t}{2},x\right).
$$
This map onto $I\times I^n$ has continuous right inverses
$$
s_m(y,x)=(2\pi m+\arccos(1-2y),x),\qquad m=0,1,\ldots
$$
whose images lie entirely at heights at least $2\pi m$.

Suppose the remainder has dimension at most $n$. Given a finite
open cover $(U_i)$ of $I\times I^n$, pull it back along the extension
$\bar p$ of $p$ to $\beta H(I^n)$. As in the
[cross-section argument](half-cylinder-dimension-lower.md), there are
open sets $W_i\subseteq\bar p^{-1}(U_i)$ of multiplicity at most $n+1$
covering the remainder. Their union contains the whole cylinder above
some height, so contains the image of $s_m$ for large $m$.
Thus the $s_m^{-1}(W_i)$ form an open shrinking of $(U_i)$ covering
$I^{n+1}$ with multiplicity at most $n+1$. But $I^{n+1}$ has dimension at least $n+1$, as shown in the proof of the
[lower bound for remainders over cubes](half-cylinder-cube-dimension.md),
a contradiction.
$\blacksquare$
