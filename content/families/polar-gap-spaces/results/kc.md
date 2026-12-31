---
name: Compact subsets are closed
order: 2
status: lean
lean: TopologyByExample.Alpha.PolarGap.kc
---
## Statement

Every [polar space](../index.md) is [KC](../../../properties/kc-space.md).

## Proof

The space has [unique sequential limits](../values/unique-sequential-limits.md)
and is [Fréchet–Urysohn](../values/frechet-urysohn.md), hence
[sequential](../../../theorems/frechet-urysohn-implies-sequential.md).
Thus its [compact subsets are closed](../../../theorems/sequential-unique-sequential-limits-implies-kc.md).
$\blacksquare$
