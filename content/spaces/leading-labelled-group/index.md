---
name: 'Fréchet leading-index group with $\alpha_4$ failing $\alpha_3$'
family: leading-index-groups
construction: base
order: 2
hypothesis: [t1-labels, isolated, frechet-labels, four, not-three]
hypothesis_phrase: '$X$ is Fréchet–Urysohn and $T_1$, has $\alpha_4$, fails $\alpha_3$ and has all points except $r$ isolated'
witness:
  X: TopologyByExample.Alpha.Slice.Point
  r: TopologyByExample.Alpha.LeadingSlice.root
  e: TopologyByExample.Alpha.LeadingSlice.code
witness_proofs:
  t1-labels: TopologyByExample.Alpha.Slice.separation.1
  isolated: TopologyByExample.Alpha.LeadingSlice.isolated
  frechet-labels: TopologyByExample.Alpha.Slice.frechet
  four: TopologyByExample.Alpha.Slice.four
  not-three: TopologyByExample.Alpha.Slice.not_three
example: 'the free abelian group with indices labelled by positive integers from a labelled almost-disjoint family'
example_name: 'the leading-index group from the labelled almost-disjoint family'
lean:
  module: TopologyByExample.Spaces.AlphaTwoLeadingSlice
forms:
  subject: 'a Fréchet leading-index group with $\alpha_4$ failing $\alpha_3$'
---
## Definition

Use the [leading-index construction](../../families/leading-index-groups/index.md)
with a Fréchet–Urysohn $T_1$ space $X$ having $\alpha_4$ but
failing $\alpha_3$, in which every point other than $r$ is isolated.
For the example use the
[space of a labelled almost-disjoint family](../labelled-almost-disjoint-space/index.md)
with $r=0$ and $e(n)=n+1$. This space has
[$\alpha_4$](../labelled-almost-disjoint-space/alpha-4.md) and
[fails $\alpha_3$](../labelled-almost-disjoint-space/alpha-3.md).

## Description

These groups are [countable](../../families/leading-index-groups/values/countable.md),
[regular](../../families/leading-index-groups/index.md),
[homogeneous](../../families/leading-index-groups/values/homogeneous.md) and
[Fréchet–Urysohn](../../families/leading-index-groups/values/frechet-urysohn.md).
They and all their dense subspaces
[have $\alpha_4$ and fail $\alpha_3$](../../families/leading-index-groups/results/alpha.md).
Thus they also fail the
[Ramsey property](../../theorems/ramsey-implies-alpha-3.md).
