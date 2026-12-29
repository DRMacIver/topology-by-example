---
name: Making two stationary fixed points into a source and a sink
kind: general
concerns: {properties: [compact, cw-complex, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.normalize
---
## Statement

Let $J_t$ be an isotopy from the identity of a
[compact](../properties/compact.md) metric
[CW-complex](../properties/cw-complex.md) $X$. Let
$e\colon\mathbb R^3\to X$ be an open embedding. Suppose the fixed
points of $f=J_1$ form a finite set $e(S)$, that $J_t$ fixes
$e(S)$ pointwise for all $t$ and that $f$ is affine near each of
these points in the given chart.

For a [finitely additive distribution of the Lefschetz number](lefschetz-finite-additivity.md)
$I$, let $x,y$ be distinct members of $S$ with
$$
 I(\{e(x)\},f)=-1,\qquad I(\{e(y)\},f)=1.
$$
There is an isotopy $L_t$ satisfying the same fixed set,
stationarity and affine conditions, whose final map satisfies
$$
 L_1(e(x+v))=e(x+2v),\qquad L_1(e(y+v))=e(y+v/2)
$$
for all sufficiently small $v$.

## Proof

Each linear part is injective because $f$ is injective.
A nonzero fixed vector would give a line of fixed points locally,
so the difference from the identity is invertible too. The
[radial model theorem](stationary-three-dimensional-germ.md)
gives polygonal paths of regular matrices from these two linear
parts to the indicated scalar maps.

Realize the first path by the
[local changes of coordinates](manifold-affine-pair-removal.md)
for a regular segment. In detail, for sufficiently close consecutive
matrices $A,B$ precompose in centred coordinates with
$$
 v\longmapsto v+\rho(\|v\|)(A^{-1}B-1)v,
$$
where $\rho$ decreases linearly from one to zero between half the
chosen radius and the radius, and is constant on either side.
The perturbation has Lipschitz constant at most
$3\|A^{-1}B-1\|<1$, so this gives a homeomorphism. Its composite
with $A$ uses at each point a matrix on the regular segment and
therefore fixes only zero there. Take each ball inside the current
affine neighbourhood and away from all other marks.

The total precomposition is compactly supported in the chart
and fixes every mark. Shrink its support to a point by Alexander's
trick to obtain an isotopy from the identity. All marked tracks
remain in the chart. [Straighten these tracks](stationary-finite-isotopy.md)
before composing with $J_t$. This realizes the first path while
retaining stationarity and the original germ at $y$. Repeat with
the second path, preserving the new germ at $x$. $\blacksquare$
