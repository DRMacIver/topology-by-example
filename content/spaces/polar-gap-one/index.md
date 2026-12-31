---
name: 'Compact non-Hausdorff KC space with $\alpha_1$ from a gap'
family: polar-gap-spaces
hypothesis: [cofinal-if-small]
order: 2
requires: [tower-number-continuum]
witness:
  G: '(TopologyByExample.Alpha.PolarGap.exists_of_continuum required_pos_tower_2d_number_2d_continuum).choose'
witness_proofs:
  cofinal-if-small: '(TopologyByExample.Alpha.PolarGap.exists_of_continuum required_pos_tower_2d_number_2d_continuum).choose_spec'
example: 'a gap cofinal on both sides under CH, or the tower partition when the tower number exceeds $\aleph_1$'
example_name: 'the polar space with $\alpha_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.AlphaTwoPolar
forms:
  subject: 'the polar space with $\alpha_1$'
---
## Definition

Assume [$\mathfrak t=\mathfrak c$](../../axioms/tower-number-continuum.md),
as [holds under CH](../../theorems/ch-implies-tower-number-continuum.md).
Take the [polar space](../../families/polar-gap-spaces/index.md)
of a gap chosen as follows. If $\mathfrak t=\aleph_1$ then the
[continuum hypothesis](../../axioms/ch.md) holds, so take a gap in which
[each side is cofinal in the opposite polar](../../families/polar-gap-spaces/results/cofinal.md).
If $\mathfrak t>\aleph_1$, any gap works, for example the
[tower partition](../../families/two-sided-gaps/results/cleared.md).

## Description

This [countable](../../families/polar-gap-spaces/values/countable.md)
[compact](../../families/polar-gap-spaces/values/compact.md) space is
[KC](../../families/polar-gap-spaces/results/kc.md) and
[non-Hausdorff](../../families/polar-gap-spaces/values/not-t2.md).
It is [Fréchet–Urysohn](../../families/polar-gap-spaces/values/frechet-urysohn.md)
and has [$\alpha_1$](../../families/polar-gap-spaces/values/alpha-1.md).
It therefore has [$\alpha_{1.5}$](../../theorems/alpha-1-implies-alpha-1-5.md)
and [$\alpha_2$](../../theorems/alpha-1-5-implies-alpha-2.md), making it
[strictly Fréchet–Urysohn](../../theorems/frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).

The [square](../polar-gap-one-square/index.md) and the
[countable power](../countable-power-polar-gap-one/index.md)
have $\alpha_1$ and fail to be sequential.
