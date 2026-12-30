---
name: A closed copy of Ostaszewski’s space with dense compact complement
status: lean
lean: TopologyByExample.HalfLineBridges.Example.presentation
---
## Statement

The centres form a closed copy of $O$. Its complement is a dense
compact open subspace covered by two open circles. The construction
has all the conclusions of the
[two-circle theorem](../../../theorems/two-circle-real-charts.md).

## Proof

Ostaszewski’s space is
[locally countable](../../ostaszewski-space/locally-countable.md),
[locally compact](../../ostaszewski-space/locally-compact.md) and
[Hausdorff](../../ostaszewski-space/t2.md). These are the hypotheses
for the [bases of disjoint tails](../../../theorems/locally-countable-disjoint-tail-basis.md).
It is [hereditarily separable](../../ostaszewski-space/hereditarily-separable.md),
so has [countable spread](../../../theorems/hereditarily-separable-implies-countable-spread.md).
In particular the isolated points form a countable set. The
[two-circle theorem](../../../theorems/two-circle-real-charts.md)
therefore applies to the chosen bases. $\blacksquare$
