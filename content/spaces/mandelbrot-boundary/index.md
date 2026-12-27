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
