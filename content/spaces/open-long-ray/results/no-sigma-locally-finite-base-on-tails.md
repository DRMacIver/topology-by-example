---
name: No closed tail has a σ-locally finite base
status: lean
lean: TopologyByExample.OpenLongRay.not_sigmaLocallyFiniteBase_Ici
order: 3
---
## Statement

For every point $a$ in the open long ray $M$, the closed ray
$C = \{x \in M : x \ge a\}$ has no
[σ-locally finite base](../../../properties/sigma-locally-finite-base.md).

## Proof

The subspace $C$ is [countably compact](rays-countably-compact.md). If $C$ had a
σ-locally finite base, it would be
[second countable](../../../theorems/countably-compact-sigma-locally-finite-base-implies-second-countable.md),
hence [Lindelöf](../../../theorems/second-countable-implies-lindelof.md), and
therefore [compact](../../../theorems/lindelof-countably-compact-implies-compact.md).
However, $C$ carries the order topology and has no greatest element, so it is
[not compact](../../../theorems/no-greatest-element-not-compact.md). $\blacksquare$
