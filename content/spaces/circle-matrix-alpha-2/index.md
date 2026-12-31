---
name: 'Connected pseudocompact Ramsey group with $\alpha_2$ but without $\alpha_{1.5}$'
family: circle-matrix-groups
hypothesis: [small, two]
witness:
  b: '(TopologyByExample.Alpha.Torus.both required_pos_pseudo_2d_intersection_2d_number_2d_continuum).1.choose'
witness_proofs:
  small: '(TopologyByExample.Alpha.Torus.both required_pos_pseudo_2d_intersection_2d_number_2d_continuum).1.choose_spec.2'
  two: '(TopologyByExample.Alpha.Torus.both required_pos_pseudo_2d_intersection_2d_number_2d_continuum).1.choose_spec.1'
example: 'the extension of a countable input obtained from the sparse tower'
example_name: 'the connected pseudocompact Ramsey group with $\alpha_2$ but without $\alpha_{1.5}$'
order: 1
construction: base
requires: [pseudo-intersection-number-continuum]
lean:
  module: TopologyByExample.Spaces.AlphaTwoTorusGaps
forms:
  subject: 'the connected pseudocompact Ramsey group with $\alpha_2$ but without $\alpha_{1.5}$'
---
## Definition

Assume [$\mathfrak p=\mathfrak c$](../../axioms/pseudo-intersection-number-continuum.md).
In the [circle matrix family](../../families/circle-matrix-groups/index.md)
choose a countably infinite Ramsey group $G$ with $\alpha_2$ and
without $\alpha_{1.5}$. A [suitable input](../../theorems/circle-matrix-two-gap.md)
is obtained from the sparse tower.
The construction only requires $\mathfrak p=\mathfrak b$. The bounds
[$\mathfrak p\le\mathfrak b$](../../theorems/pseudo-intersection-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](../../theorems/bounding-number-bounds.md)
give this equality under the stated hypothesis.

## Description

The resulting group is
[connected](../../families/circle-matrix-groups/values/connected.md),
[pseudocompact](../../families/circle-matrix-groups/values/pseudocompact.md)
and [Ramsey](../../families/circle-matrix-groups/results/ramsey.md).
It [has $\alpha_2$](../../families/circle-matrix-groups/values/two-alpha-2.md)
and [fails $\alpha_{1.5}$](../../families/circle-matrix-groups/values/two-alpha-1-5.md).
It is [nonseparable](../../families/circle-matrix-groups/values/separable.md)
despite the [countable chain condition](../../families/circle-matrix-groups/values/countable-chain-condition.md).
All [compact subsets](../../families/circle-matrix-groups/values/small-compact-sets-countable.md)
are countable.
