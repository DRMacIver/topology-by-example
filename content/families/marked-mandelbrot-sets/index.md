---
name: Marked Mandelbrot sets
parameters: 'a complex starting point $z$'
conditions:
  - id: critical
    statement: '$z=0$'
    lean: 'z = 0'
    implies: [has-interior]
    implies_proof: 'by subst z; exact TopologyByExample.nonempty_interior_markedMandelbrotSet_of_norm_le_one (by simp)'
  - id: noncritical
    statement: '$z\ne 0$'
    lean: 'z ≠ 0'
  - id: cantor
    statement: '$M_z$ is totally disconnected'
    lean: 'IsTotallyDisconnected (TopologyByExample.markedMandelbrotSet z)'
    property: totally-disconnected
    implies: [noncritical, empty-interior]
    implies_proof: 'by first | exact TopologyByExample.ne_zero_of_isTotallyDisconnected_markedMandelbrotSet h_cantor | exact TopologyByExample.interior_eq_empty_of_isTotallyDisconnected h_cantor'
  - id: large
    statement: '$|z|\ge 2$'
    lean: '2 ≤ ‖z‖'
    implies: [cantor]
    implies_proof: 'TopologyByExample.isTotallyDisconnected_markedMandelbrotSet h_large'
  - id: nondegenerate
    statement: '$M_z$ contains a connected subset with at least two points'
    lean: '¬IsTotallyDisconnected (TopologyByExample.markedMandelbrotSet z)'
    property: '~totally-disconnected'
  - id: empty-interior
    statement: '$M_z$ has empty interior'
    lean: 'interior (TopologyByExample.markedMandelbrotSet z) = ∅'
  - id: has-interior
    statement: '$M_z$ has nonempty interior'
    lean: '(interior (TopologyByExample.markedMandelbrotSet z)).Nonempty'
    implies: [nondegenerate]
    implies_proof: 'TopologyByExample.not_isTotallyDisconnected_markedMandelbrotSet_of_interior h_has_interior'
lean:
  binders: '(z : ℂ)'
  space: '↥(TopologyByExample.markedMandelbrotSet z)'
  module: TopologyByExample.Spaces.MarkedMandelbrotSets
forms:
  subject: a marked Mandelbrot set
---
## Definition

Fix a starting point $z\in\mathbb C$, called the *mark*. For each $c\in\mathbb C$
put $f_c(w)=w^2+c$. The **marked Mandelbrot set** is the plane subspace
$$
 M_z=\{c\in\mathbb C:\sup_{n\ge0}|f_c^n(z)|<\infty\}.
$$
Equivalently $c\in M_z$ if and only if $z$ lies in the
[filled Julia set](../filled-quadratic-julia-sets/index.md) $K_c$.
At the critical point we recover the [Mandelbrot set](../../spaces/mandelbrot-set/index.md)
$M=M_0$.

## Description

The very first iterate identifies $M_z$ with $M_{-z}$. There are
[no further coincidences](results/comparison.md), even if we test inclusion
on just the [boundary](../marked-mandelbrot-boundaries/index.md).

The critical mark is [the only one giving a connected set](results/connectedness.md).
It is also [the only one giving local connectedness](results/local-connectivity.md).
For every other mark there are [clopen Cantor neighbourhoods](results/patches.md)
outside $M$. Yet the [interior can contain discs](results/interior.md).
For real marks, the [transition to Cantor space](results/real-marks.md)
occurs exactly at $|z|=2$.

As $z$ tends to zero, the sets and their boundaries
[converge simultaneously](results/critical-limit.md) in the Hausdorff metric.
A compact set between $\partial M_z$ and $M_z$
[determines $z^2$ continuously](results/recovery.md). Such sets
[stay a positive distance away](results/separation.md) from all
Julia sets and filled Julia sets, uniformly over both parameters.
Every based map from a positive-dimensional sphere [contracts](results/homotopy.md), even though
the space need not be connected. For a noncritical mark the only
nonzero integral homology group is in degree zero and has
[rank continuum](results/rank.md).
