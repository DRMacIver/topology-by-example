---
name: Quadratic Julia sets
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
    property: locally-connected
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
  - id: finite-orbit
    statement: 'the orbit of $0$ is finite'
    lean: '(TopologyByExample.quadraticPostcriticalSet c).Finite'
  - id: strictly-preperiodic
    statement: 'the orbit of $0$ is finite and never returns to $0$'
    lean: 'c ∈ TopologyByExample.quadraticMisiurewiczSet'
  - id: attracting
    statement: '$f_c$ has an attracting cycle'
    lean: 'c ∈ TopologyByExample.quadraticAttractors'
  - id: quarter-disc
    statement: '$|c|\le 1/4$'
    lean: '‖c‖ ≤ 1 / 4'
lean:
  binders: '(c : ℂ)'
  space: '↥(TopologyByExample.juliaSet c)'
  module: TopologyByExample.Spaces.QuadraticJuliaSets
forms:
  subject: a quadratic Julia set
---
## Definition

Fix $c\in\mathbb C$. Put $f_c(z)=z^2+c$ and let $f_c^n$ denote its $n$-fold
iterate, with $f_c^0$ the identity. The *filled Julia set* is
$K_c=\{z\in\mathbb C:\sup_{n\ge0}|f_c^n(z)|<\infty\}$.
The **quadratic Julia set** $J_c=\partial K_c$ has the plane subspace topology.
Write $M$ for the [Mandelbrot set](../../spaces/mandelbrot-set/index.md),
the parameters for which $0\in K_c$.

A *Cremer cycle* is the orbit of a point $z\in J_c$ for which $f_c^p(z)=z$
for some $p\ge1$ and the multiplier $(f_c^p)'(z)$ has modulus one and is
of infinite multiplicative order.

## Description

These [compact sets](values/compact.md) are
[connected exactly for $c\in M$](results/connectedness.md).
Outside $M$ they are [Cantor sets](results/cantor.md).
Local connectedness agrees with that of the
[filled set](../filled-quadratic-julia-sets/results/local-connectedness.md).
In the locally connected case $J_c$ is a [dendrite](results/dendrite.md) when
the interior of $K_c$ is empty and a [circle](results/circle.md) when that interior
is nonempty and connected. For a locally connected $J_c$, a disconnected interior gives
[uncountable first homology](results/groups.md), even with rational coefficients.
Whenever $J_c$ is locally connected, the same holds for
[every connected subset](results/hereditary.md) of $J_c$.
For a [Cremer cycle](../../spaces/quadratic-julia-cremer/index.md) the Julia set
is connected and fails to be locally connected. In this case a countable
union of paths [misses a dense set](results/paths.md).
The points with arbitrarily small circles are [all of $J_c$ or none](results/small-circle-dichotomy.md).
Among locally connected Julia sets [homotopy type](results/homotopy-types.md)
distinguishes homeomorphism types except among dendrites.
As the parameter varies, $J_c$ is [lower semicontinuous](results/lower-semicontinuity.md).
The [points of discontinuity](results/continuity.md) are the Mandelbrot
boundary points with $\operatorname{int} K_c\ne\varnothing$.
On compact sets of parameters with $K_c=J_c$ one has
[uniform approximation](results/approximation.md) by finite stages of
the backward orbits of the fixed points.
The [Jordan locus](results/jordan-locus.md) consists of the open main
cardioid and its cusp. Exactly the open cardioid gives
[quasicircles](results/quasicircle.md). Away from the Mandelbrot boundary
one can move $J_c$ locally in parameter space by a
[holomorphic motion of the plane](results/ambient-motion.md).
The [graph of these sets](../../spaces/quadratic-julia-graph/index.md)
is connected. [Local holomorphic sections](../../spaces/quadratic-julia-graph/results/sections.md)
pass through a dense set of points of every fibre.
Along the real ray $b\le -2$ the [sign coding](results/sign-coding.md)
varies continuously up to the interval fibre. At $b=-2$ a point has
[exactly two codes](results/two-codes.md) precisely when its orbit hits zero.
The [real Julia strip](../../spaces/real-julia-strip/index.md)
assembles this coding into a planar continuum. In every $J_c$
the backward orbit of each $y\in J_c$ is a
[dense copy of the rationals](results/rational-backward-orbits.md).
The inclusion $J_c\subseteq K_b$ [forces $c=b$](results/containment.md).
One can [recover $c$ continuously](results/recovery.md) from any compact
set between $J_c$ and $K_c$. Even with this freedom there is a
[uniform Hausdorff gap](../marked-mandelbrot-sets/results/separation.md)
from the marked parameter sets.
[Higher homotopy and higher integral homology](results/higher.md)
vanish in every case. When $K_c$ has empty interior there is
[no positive homology](results/thin.md) at all.
