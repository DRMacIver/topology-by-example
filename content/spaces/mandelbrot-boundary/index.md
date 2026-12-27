---
name: Boundary of the Mandelbrot set
aliases: [Mandelbrot boundary, quadratic bifurcation locus]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.MandelbrotBoundary.nonempty}
lean:
  type: TopologyByExample.MandelbrotBoundary
  module: TopologyByExample.Spaces.MandelbrotBoundary
forms:
  subject: the boundary of the Mandelbrot set
---
## Definition

Write $f_c(z)=z^2+c$ and $M=\{c\in\mathbb C:(f_c^n(0))_{n\ge0}\text{ is bounded}\}$.
The **boundary of the Mandelbrot set** is $B=\partial M$, with the plane subspace
topology. Every open disc about a point of $B$ contains parameters with bounded
critical orbit and parameters with unbounded critical orbit.

## Description

The [external rays](results/rays.md) parametrise $B$ by a circle.
The boundary is [locally connected](locally-connected.md) and has
[dimension at most one](dim-at-most-one.md), yet
[semilocal simple connectivity fails](semilocally-simply-connected.md).
Both its [fundamental group](results/fundamental-group.md) and its
[rational first homology](results/rational-homology.md) are uncountable.
On the real axis it contains a [Cantor set of transcendental cut points](results/transcendental.md).
Every connected subset of $B$ is [locally connected](results/hereditary.md),
even when it is not closed.
The parameters giving a connected Julia set which fails to be locally
connected have [closure exactly $B$](results/julia-connectivity.md).
Every neighbourhood contains [small circles](results/small-circles.md)
and [a continuum of distinguishable loops](results/small-loops.md).
A homotopy equivalence to any quadratic Julia set
[must be a homeomorphism](results/julia-equivalences.md).
For a residual set of boundary parameters [every cycle repels](results/repelling.md)
and the [critical orbit](results/dense-critical-orbit.md) is dense in the common
[Julia and filled Julia set](results/empty-interior.md).
Every relatively open nonempty subset contains
[a Cantor set of such parameters](results/cantor-repelling.md).
Cremer parameters are [dense](results/cremer.md) and
[meagre](results/meagre-cremer.md) on $B$, while they are
[residual on the boundary of each component of $\operatorname{int}M$](../mandelbrot-interior/results/cremer.md).
The dynamics on the Julia sets within the quadratic family lose
[structural stability](results/structural-stability.md) precisely on $B$.
In the Euclidean metric it [fails bounded turning](results/bounded-turning.md).
The [Julia graph over $B$](../boundary-quadratic-julia-graph/index.md)
is a connected Polish space with no compact neighbourhoods.
Both it and the [filled graph over $B$](../boundary-filled-quadratic-julia-graph/index.md)
have $B$ as a retract.
Both the [Misiurewicz parameters](results/rational-misiurewicz.md)
and the [parabolic parameters](results/rational-parabolic.md)
give dense copies of $\mathbb Q$ in $B$.
The [marked boundaries](../../families/marked-mandelbrot-boundaries/index.md)
[converge to $B$](../../families/marked-mandelbrot-sets/results/critical-limit.md)
as the starting point tends to zero. Already over
$B$ the filled Julia sets have [only zero in common](results/common-points.md).
