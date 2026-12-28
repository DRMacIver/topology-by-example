---
name: Small fixed-point-free maps on manifolds of Euler characteristic zero
kind: general
concerns: {properties: [compact, connected, cw-complex, topological-manifold, euler-characteristic-zero, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.small_motion
references:
  - {source: samelson-small-maps, locator: "Theorem (b) and §§3–4", note: "Small maps on compact connected topological manifolds"}
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) [topological manifold](../properties/topological-manifold.md)
with a [CW structure](../properties/cw-complex.md), a compatible metric
$d$ and [Euler characteristic zero](../properties/euler-characteristic-zero.md).
For every $\varepsilon>0$ there is a continuous self-map $g$ of $X$,
[homotopic](../glossary/homotopy-and-retract.md) to the identity, with
$0<d(g(x),x)<\varepsilon$ for every $x\in X$.

## Proof

A connected nonempty zero-dimensional manifold is a point and has Euler
characteristic $1$. In dimension $1$ the space is a
[circle](compact-connected-one-manifold-characterisation.md).
Small nontrivial rotations work, by uniform continuity of the circle
action on the compact product. Increasing the angle continuously from
zero gives the homotopy.

*Confine the fixed points.* In dimension $m\ge 2$ choose a chart
$e\colon\mathbb R^m\to X$ whose whole image has diameter less than
$\varepsilon$, by identifying $\mathbb R^m$ with a sufficiently small
open coordinate ball. Use the maximum norm and write $B$ and $S$ for
the closed unit ball and sphere. Choose a continuous map $f$ homotopic
to the identity [moving the compact complement](manifold-move-compact-subset.md)
of $e(\mathrm{int}\,B)$. Take $f$ so close to the identity that it
moves points by less than $\varepsilon$ and takes $e(B)$ into the
chart. This is possible by compactness of $e(B)$.

Write $f(e(x))=e(x+D(x))$ on $B$. Then $D$ is continuous and has no
zero on $S$. Put
$$
\varphi(u)=D(u)/\|D(u)\|\quad(u\in S).
$$
In the following replacements all changes are inside the chart and
agree with $f$ on the boundary, so straight line interpolation in the
coordinates gives a homotopy relative to the exterior.

*Compute the obstruction.* First replace the coordinate expression
$x+D(x)$, for $x=ru$, $0<r\le 1$, by
$$
(1-t)r\bigl(u+D(u)\bigr)+2tr\varphi(u),
\qquad t=\min(1,2-2r),
$$
sending $0$ to $0$. At $r=1$ this has the required boundary value.
A fixed point with $r>0$ would give
$$
tu=\bigl((1-t)\|D(u)\|+2t\bigr)\varphi(u).
$$
The right side has norm strictly greater than $t$. Thus the only
fixed point is $e(0)$, and near it the map has the form
$ru\mapsto 2r\varphi(u)$. By the
[degree calculation at a radial fixed point](radial-fixed-point-degree.md),
$\varphi$ induces zero on $H_{m-1}(S;\mathbb Q)$.

*Remove the fixed point.* Since $m-1\ge 1$, the direction map
[extends over the ball](sphere-extension-zero-degree.md) to
$P\colon B\to S$. Now use the coordinate expression
$$
x+\bigl(\|D(x)\|+1-\|x\|\bigr)P(x).
$$
The coefficient is positive throughout $B$ and the displacement agrees
with $D$ on $S$. This replacement has no fixed point and takes values
in the chart, so the diameter bound gives the required estimate inside
the ball. Outside, the estimate and absence of fixed points hold for
$f$. $\blacksquare$
