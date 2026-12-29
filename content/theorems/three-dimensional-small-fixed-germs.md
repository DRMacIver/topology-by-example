---
name: Local realization of fixed germs of small motions in dimension three
kind: general
concerns: {properties: [compact, locally-n-euclidean, metrizable]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.LocalIsolation.localizable
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space in
which every point is the image of zero under an open embedding
$\mathbb R^3\to X$, called a chart. Give the isotopies $F_t$ from
the identity the topology of uniform convergence of $F_t(x)$ and
$F_t^{-1}(x)$ on $[0,1]\times X$.

There is a neighbourhood of the stationary isotopy in which the
following holds. If $F_1(x)=x$, then for every neighbourhood $U$
of $x$ there is a homeomorphism of $X$ fixing $X\setminus U$
pointwise and agreeing with $F_1$ near $x$.

## Proof

Use the maximum norm and write $B_r$ for the open ball about zero.
Take $R,\delta$ from the [torus trick](three-dimensional-torus-trick.md)
with displacement bound $1/4$. For a chart $e$, the formula
$h=e^{-1}F_1 e$ is defined on $\overline B_R$ and differs from
the identity there by less than $\delta$ whenever $F$ is sufficiently
close to the stationary isotopy. Indeed the two requirements on
$F_1 e(y)$ are open conditions on $(F,y)$, and $\overline B_R$
is compact.

Extend $h$ from $\overline B_{\pi/8}$ to a homeomorphism $H$ of
$\mathbb R^3$ with displacement less than $1/4$. Apply
[radial compactification](radial-compactification.md) with inner
radius $1/2$ and outer radius $1$. On $B_b$, where
$b=\min(\pi/8,1/4)$, both the point and its image under $H$ are in
$B_{1/2}$. The resulting map therefore agrees with $h$ on $B_b$.
Carry it through $e$ and extend by the identity. This gives a
homeomorphism $g$ supported in $e(\overline B_1)$ which agrees
with $F_1$ on $e(B_b)$.

For a fixed point $x\in e(B_b)$ of $F_1$, choose a concentric
pair of coordinate balls about $e^{-1}(x)$, the larger containing
$\overline B_1$ and the smaller mapping into $U$. An increasing
piecewise linear change of radius takes the larger ball into the
smaller, fixing a neighbourhood of the centre and all sufficiently
large radii. It gives a homeomorphism $A$ of $X$ by extension
through $e$. Then $AgA^{-1}$ fixes $X\setminus U$ and agrees with
$g$ near $x$ since $g(x)=x$.

Finitely many of the sets $e(B_b)$ cover $X$. Intersect the
corresponding neighbourhoods of the stationary isotopy.
$\blacksquare$
