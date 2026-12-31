---
name: 'Fixed points from upper limits of distances between orbits'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_asymptotic_integral
---
## Statement

Let $f$ be a continuous self-map of a nonempty plane
[continuum](../properties/continuum-space.md) $K$ with
[connected](../properties/connected.md) complement.
Suppose for some $0<\varepsilon\le1$ and all $x,y\in K$ with
$0<d=|x-y|<\varepsilon$ that
$$
\limsup_{n\to\infty}|f^n(x)-f^n(y)|\le d+E(d),
$$
where $E:(0,1]\to(0,\infty)$ is nondecreasing and
$\int_0^1 t/E(t)\,dt=\infty$. Then $f$ has a fixed point.

## Proof

Use the [finite sums theorem](planar-asymptotic-error-sums.md)
with the constant sequence of ones. Passing from the iterates
$f^n$ to $f^{n+1}$ leaves the upper limits unchanged.
$\blacksquare$

For instance $E(t)=Ct^2(1+\log(1/t))$ is allowed for any $C>0$, as
in the [single-step estimate](planar-fixed-by-log-error.md). Its
derivative $Ct(1+2\log(1/t))$ is positive on $(0,1]$, and the
substitution $u=\log(1/t)$ gives
$$
\int_0^1\frac{t}{E(t)}\,dt=\frac1C\int_0^\infty\frac{du}{1+u}=\infty.
$$
