---
name: Marked Mandelbrot boundaries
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
  space: '↥(frontier (TopologyByExample.markedMandelbrotSet z))'
  module: TopologyByExample.Spaces.MarkedMandelbrotSets
forms:
  subject: a marked Mandelbrot boundary
---
## Definition

For $f_c(w)=w^2+c$ and fixed $z\in\mathbb C$, put
$M_z=\{c\in\mathbb C:\sup_{n\ge0}|f_c^n(z)|<\infty\}$.
The **marked Mandelbrot boundary** is the frontier $\partial M_z$ of this
[parameter set](../marked-mandelbrot-sets/index.md) in the complex plane,
with its subspace topology. At $z=0$ it is the
[ordinary Mandelbrot boundary](../../spaces/mandelbrot-boundary/index.md).

## Description

At a [dense set of parameters](results/short-landings.md) on this boundary,
the marked orbit eventually lands on a repelling fixed point or a repelling
two-cycle. For a [residual set of parameters](results/recurrence.md)
the orbit never repeats and its [limit set](results/omega-limit.md)
is the entire Julia set.

Passing to the boundary [preserves the space of components](results/components.md).
The boundary has [dimension at most one](values/dim-at-most-one.md).
When $M_z$ contains an open disc, the whole set
[exceeds this bound](../marked-mandelbrot-sets/values/higher-dimension.md).
The integral homology of this family is
[never finitely generated](values/finitely-generated-homology.md).
At zero the obstruction lies in degree one and at all other marks
it lies in degree zero. In [higher degrees](results/higher.md)
homotopy and integral homology vanish.
