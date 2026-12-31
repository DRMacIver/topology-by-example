---
name: 'Connected pseudocompact Ramsey group with $\alpha_3$ but without $\alpha_{2}$'
family: circle-matrix-groups
hypothesis: [small, three]
witness:
  b: '(TopologyByExample.Alpha.Torus.both required_pos_pseudo_2d_intersection_2d_number_2d_continuum).2.choose'
witness_proofs:
  small: '(TopologyByExample.Alpha.Torus.both required_pos_pseudo_2d_intersection_2d_number_2d_continuum).2.choose_spec.2'
  three: '(TopologyByExample.Alpha.Torus.both required_pos_pseudo_2d_intersection_2d_number_2d_continuum).2.choose_spec.1'
example: 'the extension of a countable input obtained from a family of binary characters'
example_name: 'the connected pseudocompact Ramsey group with $\alpha_3$ but without $\alpha_{2}$'
order: 2
construction: base
requires: [pseudo-intersection-number-continuum]
lean:
  module: TopologyByExample.Spaces.AlphaTwoTorusGaps
forms:
  subject: 'the connected pseudocompact Ramsey group with $\alpha_3$ but without $\alpha_{2}$'
---
## Definition

Assume [$\mathfrak p=\mathfrak c$](../../axioms/pseudo-intersection-number-continuum.md).
In the [circle matrix family](../../families/circle-matrix-groups/index.md)
choose a countably infinite Ramsey group $G$ with $\alpha_3$ and
without $\alpha_{2}$. A [suitable input](../../theorems/circle-matrix-three-gap.md)
is obtained from a family of binary characters.

## Description

The resulting group is
[connected](../../families/circle-matrix-groups/values/connected.md),
[pseudocompact](../../families/circle-matrix-groups/values/pseudocompact.md)
and [Ramsey](../../families/circle-matrix-groups/results/ramsey.md).
It [has $\alpha_3$](../../families/circle-matrix-groups/values/alpha-3.md)
and [fails $\alpha_{2}$](../../families/circle-matrix-groups/values/three-alpha-2.md).
It is [nonseparable](../../families/circle-matrix-groups/values/separable.md)
despite the [countable chain condition](../../families/circle-matrix-groups/values/countable-chain-condition.md).
All [compact subsets](../../families/circle-matrix-groups/values/small-compact-sets-countable.md)
are countable.
