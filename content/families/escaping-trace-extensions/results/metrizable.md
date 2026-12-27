---
name: 'Metrizability of the extension'
order: 21
status: lean
lean: TopologyByExample.EscapingTraces.Data.metrizable_iff
---
## Statement

The extension $Y$ is [metrizable](../../../properties/metrizable.md)
if and only if $X$ is compact and metrizable.

## Proof

*Sufficiency.* A compact metrizable space has a countable base,
obtained by taking balls of radii $2^{-n}$ from a finite subcover
at each $n$. Thus $Y$ is [second countable](second.md),
[regular](../values/regular.md) and [Hausdorff](../values/t2.md),
hence [metrizable](../../../theorems/regular-t2-second-countable-implies-metrizable.md).

*Necessity.* Metrizability [passes to subspaces](../../../theorems/subspace-metrizable.md)
and [implies paracompactness](../../../theorems/metrizable-implies-paracompact.md).
Apply the [paracompactness criterion](paracompact.md). $\blacksquare$
