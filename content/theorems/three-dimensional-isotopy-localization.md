---
name: Localising an isotopy that fixes the centre of a three-dimensional chart
kind: general
concerns:
  properties: [metrizable]
status: lean
lean: TopologyByExample.FixedPointIndex.TorusTrick.localizes_unit
---
## Statement

Let $X$ be a metric space, $e:\mathbb R^3\to X$ an open embedding
and $z=e(0)$. Give $\mathbb R^3$ the maximum norm and write $B_r$
for the open ball of radius $r$ about zero. Suppose $G_t$ is an
isotopy of $X$ from the identity with $G_t(z)=z$ for all
$t\in I=[0,1]$.

There is an isotopy $J_t$ from the identity fixing every point
outside $e(B_1)$ such that $J_t=G_t$ on a common neighbourhood
of $z$ for all $t$. Here an isotopy has both forward and inverse
evaluations continuous in time and space.

## Proof

Call such an isotopy $G$ *localisable* if it admits $J$ as above.
We first prove that in a jointly continuous family of isotopies
fixing $z$, all members sufficiently near a stationary parameter
are localisable.

Choose $R,\delta$ by the
[parametric torus trick](parametric-torus-trick.md) with
$\varepsilon=1$ and parameter space $I$. At the stationary
parameter, the coordinate formulas $h_t(x)=e^{-1}G_t e(x)$ are
defined throughout $I\times\overline B_R$ and equal $x$.
The conditions that $G_t e(x)$ lie in the chart and that
$\|h_t(x)-x\|<\delta$ are open in parameter, time and point.
By compactness of $I\times\overline B_R$ they hold throughout
this product for nearby parameters.

For each such parameter, obtain the extensions $H_t$ given by
the torus trick. The initial map $H_0$ fixes
$\overline B_{\pi/8}$, so $F_t=H_tH_0^{-1}$ still agrees with
$h_t$ there. The maps $F_t$ start at the identity and move each
point by at most two. The continuous bijection
$(t,x)\mapsto(t,F_t(x))$ is proper by this bound, hence a
homeomorphism. In particular $F_t$ is an isotopy.

Use [radial compactification](radial-compactification.md) with
inner radius $1/2$ and outer radius $1$. The boundary displacement
estimate is uniform in $t$, so this gives an isotopy fixing the
complement of $B_1$. Since $F_t(0)=0$ and $I$ is compact, a common
neighbourhood of zero in $B_{1/2}\cap B_{\pi/8}$ stays in $B_{1/2}$
under all $F_t$. There the compactified maps still agree with $h_t$.
Transport through $e$ and extend by the identity. This is continuous
for both evaluations since the maps already fix the exterior of the
compact set $e(\overline B_1)$.

For an arbitrary $G$, put $G^a_t=G_{\min(t,a)}$. For each $a$,
the two families
$$
G^b_t(G^a_t)^{-1},\qquad G^a_t(G^b_t)^{-1}
$$
are stationary at $b=a$. Hence both are localisable for all $b$
sufficiently near $a$. If $G^a$ is localisable, compose its
localisation with that of the first family to localise $G^b$.
Indeed a small enough neighbourhood of $z$ stays in the region
of agreement for the second map under all $G^a_t$, by compactness
of $I$. The other family gives the converse. Thus the set of
$a$ for which $G^a$ is localisable is open and closed in $I$.
It contains zero and therefore one. $\blacksquare$
