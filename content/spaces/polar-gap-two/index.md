---
name: 'Compact non-Hausdorff KC space with $\alpha_2$ from a tower partition'
family: polar-gap-spaces
hypothesis: [partitions]
order: 1
witness:
  G: TopologyByExample.TwoSidedGap.towerPartition.cleared
witness_proofs:
  partitions: TopologyByExample.TwoSidedGap.partitions_cleared
example: 'the partition of the shifted tower complements with empty initial layers'
example_name: 'the polar space of the tower partition'
construction: base
lean:
  module: TopologyByExample.Spaces.AlphaTwoPolar
forms:
  subject: 'the polar space of the tower partition'
---
## Definition

Take the [polar space](../../families/polar-gap-spaces/index.md)
of the gap obtained by
[partitioning the shifted tower complements](../../families/two-sided-gaps/results/partition.md)
and [emptying the first pair of layers](../../families/two-sided-gaps/results/cleared.md).

## Description

This [countable](../../families/polar-gap-spaces/values/countable.md)
[compact](../../families/polar-gap-spaces/values/compact.md) space is
[KC](../../families/polar-gap-spaces/results/kc.md) but
[non-Hausdorff](../../families/polar-gap-spaces/values/not-t2.md).
It is [Fréchet–Urysohn](../../families/polar-gap-spaces/values/frechet-urysohn.md)
and has [$\alpha_2$](../../families/polar-gap-spaces/values/alpha-2.md),
so it is [strictly Fréchet–Urysohn](../../theorems/frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).

Both the [square](../polar-gap-two-square/index.md) and the
[countable power](../countable-power-polar-gap-two/index.md)
retain $\alpha_2$ and fail to be sequential. When
[$\mathfrak t>\aleph_1$](../../axioms/tower-number-aleph-one.md)
the factor even has [$\alpha_1$](../../families/polar-gap-spaces/results/large.md).
