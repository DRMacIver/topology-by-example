---
name: No closed tail has a σ-locally finite base
status: lean
lean: TopologyByExample.OpenLongRay.not_sigmaLocallyFiniteBase_Ici
order: 3
---
## Statement

For every point $a$ in the open long ray $M$, the tail
$C=\{x\in M:x\ge a\}$ has no [σ-locally finite base](../../../properties/sigma-locally-finite-base.md).

## Proof

The tail $C$ is [countably compact](rays-countably-compact.md), so a
σ-locally finite base would make it [second countable](../../../theorems/countably-compact-sigma-locally-finite-base-implies-second-countable.md)
and hence [Lindelöf](../../../theorems/second-countable-implies-lindelof.md).
Every open cover of $C$ would have a countable subcover and then a finite
subcover. But $C$ has its order topology and has no greatest element, so it
is [not compact](../../../theorems/no-greatest-element-not-compact.md). $\blacksquare$
