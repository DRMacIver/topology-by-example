---
name: Filled quadratic Julia sets
parameters: 'a complex number $c$'
conditions:
  - id: bounded
    statement: '$c\in M$'
    lean: 'c ∈ TopologyByExample.mandelbrotSet'
  - id: escaping
    statement: '$c\notin M$'
    lean: 'c ∉ TopologyByExample.mandelbrotSet'
    implies: [empty-interior]
    implies_proof: 'TopologyByExample.interior_filledJuliaSet_of_notMem h_escaping'
  - id: locally-connected
    statement: '$J_c$ is locally connected'
    lean: 'LocallyConnectedSpace (TopologyByExample.juliaSet c)'
    implies: [bounded]
    implies_proof: '@TopologyByExample.mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet c h_locally_connected'
  - id: empty-interior
    statement: '$K_c$ has empty interior'
    lean: 'interior (TopologyByExample.filledJuliaSet c) = ∅'
  - id: has-interior
    statement: '$K_c$ has nonempty interior'
    lean: '(interior (TopologyByExample.filledJuliaSet c)).Nonempty'
    implies: [noninterval]
    implies_proof: 'TopologyByExample.ne_neg_two_of_interior_nonempty h_has_interior'
  - id: one-component
    statement: 'the interior of $K_c$ is nonempty and connected'
    lean: 'IsConnected (interior (TopologyByExample.filledJuliaSet c))'
    implies: [has-interior]
    implies_proof: 'h_one_component.nonempty'
  - id: many-components
    statement: 'the interior of $K_c$ is disconnected'
    lean: '¬ IsPreconnected (interior (TopologyByExample.filledJuliaSet c))'
    implies: [has-interior]
    implies_proof: 'TopologyByExample.interior_nonempty_of_not_isPreconnected h_many_components'
  - id: interval
    statement: '$c=-2$'
    lean: 'c = -2'
    implies: [locally-connected, empty-interior]
    implies_proof: 'by subst c; first | exact TopologyByExample.locallyConnectedSpace_juliaSet_neg_two | exact TopologyByExample.interior_filledJuliaSet_neg_two'
  - id: noninterval
    statement: '$c\ne-2$'
    lean: 'c ≠ -2'
  - id: jordan
    statement: '$J_c$ is a Jordan curve'
    lean: 'TauCeti.IsJordanCurve (TopologyByExample.juliaSet c)'
lean:
  binders: '(c : ℂ)'
  space: '↥(TopologyByExample.filledJuliaSet c)'
  module: TopologyByExample.Spaces.FilledQuadraticJuliaSets
forms:
  subject: a filled quadratic Julia set
---
## Definition

Fix $c\in\mathbb C$ and iterate $f_c(z)=z^2+c$, starting with $f_c^0(z)=z$.
The **filled quadratic Julia set** is
$$
K_c=\{z\in\mathbb C:\sup_{n\ge0}|f_c^n(z)|<\infty\}
$$
with the plane subspace topology. Its boundary is the
[Julia set](../quadratic-julia-sets/index.md) $J_c$.
Write $M$ for the [Mandelbrot set](../../spaces/mandelbrot-set/index.md)
of parameters for which $0\in K_c$.

## Description

The filled sets are [compact](values/compact.md). The orbit of $0$ determines
[connectedness](results/connectedness.md). When this orbit escapes, $K_c$ carries
the [full shift on two symbols](results/shift.md). When $J_c$ is locally connected,
$K_c$ is a [retract of the plane](results/retract.md).
It is a [closed disc precisely when $J_c$ is a circle](results/closed-disc.md).
The [number of components of its interior](results/components.md) is zero, one or infinite.
