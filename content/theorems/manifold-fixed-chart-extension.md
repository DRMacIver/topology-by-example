---
name: A compactly supported coordinate model around all fixed points of an isotopy endpoint
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.isotopy_chart_extension
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space. Suppose that
for a fixed $m\ge4$ every point is the image of zero under an open
embedding $\mathbb R^m\to X$, called a chart. Fix $o\in X$ and a
coordinate axis $A\subseteq\mathbb R^m$.

There are an isotopy $H_t$ of $X$ from the identity, a chart $e$
and a homeomorphism $g$ of $\mathbb R^m$ equal to the identity
outside a compact set with
$$
o\in\operatorname{Fix}(H_1)\subseteq e(A\cap(-1,1)^m),\qquad
H_1(e(z))=e(g(z))\quad(z\in[-1,1]^m).
$$
Moreover, for every neighbourhood $U$ of $o$ there is a
homeomorphism of $X$ fixing the complement of $U$ that agrees
with $H_1$ near $o$. Each $H_t$ is a homeomorphism, and both
$H_t(x)$ and $H_t^{-1}(x)$ are continuous in $(t,x)$.

## Proof

*Retaining a prescribed fixed point.* Begin with a chart centred
at $o$ whose unit cube has arbitrarily small diameter in $X$.
Use the maximum norm in its coordinates. Let $c$ halve radii up
to $1/2$, interpolate linearly from there to radius one and fix
the exterior of the unit cube. This homeomorphism is the endpoint
of an isotopy supported in the cube by conjugating it by dilations
with factors increasing from zero to one, taking the identity at
time zero. It fixes only $o$ in the closed half-sized cube.

Apply the [patch theorem](manifold-patch-fixed-set.md) to $c$,
taking $K$ to be the complement of the open half-sized cube and
$O$ the complement of the closed cube of radius $1/4$. The
postcomposition can be smaller than the positive displacement
gap of $c$ on the closed annulus between radii $1/4$ and $1/2$.
It introduces no fixed point there and leaves $c$ unchanged near
$o$. Inside the innermost cube the fixed set is unchanged by
injectivity, since the postcomposition fixes the cube pointwise.

We have an arbitrarily small isotopy whose endpoint $h$ fixes
$o$ and has a fixed set $F$ admitting arbitrarily fine disjoint
chart box covers. Indeed, take such a cover for $F\cap K$ and
discard unused boxes. Since $o$ has positive separation from $K$,
for fine enough covers there is room for a tiny box at $o$ as well.
The germ of $h$ at $o$ can be realised inside any neighbourhood of
$o$ by halving radii near zero and tapering to the identity on a
sufficiently small cube.

*Preserving the germ during placement.* Apply the argument for a
[segment containing all fixed points](manifold-isotopy-common-arc.md)
to this small isotopy. Recall the stages that affect the endpoint.
First the small disjoint boxes allow a homotopy from the identity
to $h$ stationary on $F$. By
[placement in a perfect set](manifold-placement-perfect-set.md)
we may choose a chart $a$ with $F$ on the segment $S=a([0,v])$,
where $v$ is half the positive unit vector on $A$. These steps
leave $h$ unchanged.

Let $C$ consist of the points of $S$ whose homotopy tracks leave
$a(\mathbb R^m)$. This is a compact set missing $F$. The compact
intersection $h(C)\cap S$ lies in $a(\mathbb R^m)\setminus F$
since $h$ fixes $F$ pointwise. By
[moving a set on chart lines](manifold-lines-off-plane.md) we
can postcompose $h$ by an arbitrarily small isotopy to separate
$h(C)$ from $S$. It suffices to move points in a neighbourhood
whose closure still misses $F$ and lies in the chart. As in the
segment argument this preserves $F$ by the displacement gap on
that closure. It also preserves the germ at $o$.

The [engulfing step](manifold-engulf-arc.md) now gives a conjugation
fixing $S$ pointwise and producing an endpoint $H_1$ carrying
$S$ into its chart. Conjugation by a homeomorphism fixing $o$
preserves realisability of the germ in arbitrarily small
neighbourhoods, by conjugating the realisations as well.

*Extending the coordinates.* The
[rectangular change of coordinates](manifold-isotopy-common-chart.md)
with the distinguished coordinate on $A$ preserves that axis.
It gives a chart $e$ with $S\subseteq e(A\cap(-1,1)^m)$ and
$H_1(e([-1,1]^m))\subseteq e(\mathbb R^m)$. Apply the
[extension theorem](manifold-chart-germ-extension.md) at $e^{-1}(o)$
to obtain $g$. $\blacksquare$
