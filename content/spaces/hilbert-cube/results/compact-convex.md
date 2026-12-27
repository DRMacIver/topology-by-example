---
name: 'Keller’s theorem on compact convex sets'
order: 30
status: lean
lean: TopologyByExample.Banach.compactConvex_homeomorph_hilbertCube
---
## Statement

Let $E$ be a real vector space with a topology such that continuous linear
functionals separate points. Let $K\subseteq E$ be compact,
[second countable](../../../properties/second-countable.md) and convex.
If the differences $x-y$ with $x,y\in K$ span an infinite-dimensional
space, then $K$ is homeomorphic to the Hilbert cube $Q$.

## Proof

We choose real coordinates on $K$, build charts for successively longer
finite projections, and make the charts agree closely enough to take a limit.

*Coordinates.* The open sets
$\{(x,y)\in K^2:f(x)\ne f(y)\}$, for continuous linear functionals $f$,
cover the complement of the diagonal. This complement has a countable
base, obtained by restricting products of basic open sets, so
[a countable subcover suffices](../../../theorems/second-countable-implies-lindelof.md).
In the resulting list retain each functional whose restriction to the
span of the differences is independent of the earlier ones. The retained
functionals still separate points of $K$. If only finitely many were
retained, their joint kernel on that span would contain a nonzero vector.
Every nonzero linear combination of differences is a positive multiple of
one difference, by collecting the positive and negative coefficients and
using convexity. This contradicts separation.

The resulting map into $\mathbb R^{\mathbb N}$ embeds $K$ by compactness.
Identify $K$ with its image and let $K_n$ be its projection on the first
$n$ coordinates. Each $K_n$ has interior, since otherwise it contains no
$n$-dimensional simplex and lies in an affine hyperplane, contradicting
independence. The points of $K$ projecting to the interior of $K_n$ form
a dense open set. Indeed, one can move any point a little along a segment
towards one such point. The compact metric space $K$ is complete, so the
[Baire category theorem](../../../theorems/completely-metrizable-implies-baire.md)
gives a point in all these open sets. Translate it to the origin.

*Passing from $n$ to $n+1$.* We construct a homeomorphism
$K_n\times I\to K_{n+1}$ moving the first $n$ coordinates by as little
as desired. For $0<s<1$ cut $K_{n+1}$ down to the part $D$ over $sK_n$.
Over the interior of $K_n$ the vertical fibres are nondegenerate closed
intervals. In fact each interior point is a strict contraction towards
zero of some point of $K_n$, and there is a vertical interval about zero
over zero. The lower endpoint is convex as a function of the base point,
and the upper endpoint is concave. Both are continuous in the interior.
Indeed a bound $M$ on the absolute value bounds the slopes of secants
through a point by $2M/r$ within a ball of radius $r$ about it in the
domain, by extending the secants to the ends of a diameter. Thus scaling
by $s$ and interpolating between the endpoints identifies $K_n\times I$
with $D$.

Now $sK_{n+1}\subseteq D\subseteq K_{n+1}$. Stretch each ray from zero
linearly to take $D$ onto $K_{n+1}$. For either body $B$ the function
$p_B(x)=\inf\{t>0:x\in tB\}$ is continuous. Convexity gives
$p_B(x+y)\le p_B(x)+p_B(y)$ and a ball about zero in $B$ gives
$p_B(x)\le c\lVert x\rVert$ for some $c$. The stretch factor away from
zero is $p_D/p_{K_{n+1}}$, between $1$ and $1/s$, so the map is also
continuous at zero. Its first $n$ coordinates differ from the original
base point by at most $(1-s)\max_{x\in K_n}\lVert x\rVert$. Take $s$
sufficiently close to $1$.

*Taking the limit.* Starting with the one-point space $K_0$, this gives
homeomorphisms $h_n:I^n\to K_n$. Use the maximum norm and write
$\pi_n$ for truncation. At step $n$ require
$$
\lVert\pi_n h_{n+1}(\pi_{n+1}x)-h_n(\pi_n x)\rVert<\varepsilon_n
\qquad (x\in Q).
$$
Take $\varepsilon_0=1$ and $\varepsilon_n\le\varepsilon_{n-1}/2$
for $n\ge1$. After choosing $h_n$, make $4\varepsilon_n$ smaller
than the minimum distance between $h_n(u)$ and $h_n(v)$ for
$\lVert u-v\rVert\ge 1/n$. This minimum is positive by compactness.

Each fixed coordinate converges uniformly. The limit map $h$ is
continuous, and its values belong to $K$ since all finite prefixes
belong to the corresponding $K_n$ and $K$ is closed. Its first $n$
coordinates differ from $h_n\pi_n$ by at most $2\varepsilon_n$, so
the separation condition gives injectivity. For each $y\in K$ choose
$x_n\in Q$ with $h_n(\pi_n x_n)=\pi_n y$. Then $h(x_n)\to y$ and
$h(Q)$ is closed by compactness. Thus $h$ is a continuous bijection
from a compact space to a Hausdorff space, hence a homeomorphism.
$\blacksquare$
