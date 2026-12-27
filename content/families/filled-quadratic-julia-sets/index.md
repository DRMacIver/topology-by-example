---
name: Filled quadratic Julia sets
parameters: 'a complex number $c$'
conditions:
  - id: bounded
    statement: '$c\in M$'
    lean: 'c ∈ TopologyByExample.mandelbrotSet'
  - id: cremer
    statement: '$f_c$ has a Cremer cycle'
    lean: 'c ∈ TopologyByExample.quadraticCremerSet'
    implies: [bounded, noninterval]
    implies_proof: 'by first | exact TopologyByExample.quadraticCremerSet_subset_mandelbrotSet h_cremer | intro h; subst c; exact TopologyByExample.not_locallyConnectedSpace_juliaSet_of_cremer h_cremer TopologyByExample.locallyConnectedSpace_juliaSet_neg_two'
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

A *Cremer cycle* is the orbit of a point $z\in J_c$ for which $f_c^p(z)=z$
for some $p\ge1$ and the multiplier $(f_c^p)'(z)$ has modulus one and is
of infinite multiplicative order.

## Description

The filled sets are [compact](values/compact.md). The orbit of $0$ determines
[connectedness](results/connectedness.md). When this orbit escapes, $K_c$ carries
the [full shift on two symbols](results/shift.md). When $J_c$ is locally connected,
$K_c$ is a [retract of the plane](results/retract.md).
It is a [closed disc precisely when $J_c$ is a circle](results/closed-disc.md).
The [number of components of its interior](results/components.md) is zero, one or infinite.
The [Cremer examples](../../spaces/filled-quadratic-julia-cremer/index.md)
are connected and fail to be locally connected.
When the interior is disconnected, every plane neighbourhood of a Julia
point meets [infinitely many components](results/many-nearby.md).
If $J_c$ is also locally connected, each such neighbourhood contains
[the closures of infinitely many components](results/small-domains.md).
The map $c\mapsto K_c$ is [upper semicontinuous](results/upper-semicontinuity.md)
and [continuous wherever $c\mapsto J_c$ is continuous](results/continuity.md).
For any starting point $z$, the parameters with $z\in K_c$ satisfy a
[bound depending only on $|z|$](results/parameter-bound.md).
The [closed quasidiscs](results/quasidisc.md) occur precisely on the
open main cardioid. At the [cusp](../quadratic-julia-sets/results/jordan-locus.md),
$K_{1/4}$ is still a [closed topological disc](results/closed-disc.md), but [fails bounded turning](results/cusp.md).
The [filled graph](../../spaces/filled-quadratic-julia-graph/index.md)
has proper projections onto both the parameter and the dynamical plane.
Its complement is the [space of escaping pairs](../../spaces/quadratic-escape-pairs/index.md).
Every sequence of [weak signs](results/signs.md) occurs along a bounded orbit.
For real $c\le-2$ these orbits are [real](results/real-orbits.md)
and [determined by the signs](results/sign-separation.md).
The filled Julia sets have [no proper inclusions](results/containment.md).
Their [convergence forces convergence of parameters](results/limit.md).
Exchanging the roles of the parameter and the starting point gives
the [marked Mandelbrot sets](../marked-mandelbrot-sets/index.md).
All filled Julia sets have [trivial positive homotopy groups](results/homotopy.md)
and [vanishing positive singular homology](results/homology.md).
The same Jordan curve argument applies to
[entire sections of the filled graph](results/entire.md).
