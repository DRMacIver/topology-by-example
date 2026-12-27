---
name: '$\sigma$-compact extensions of regular spaces'
order: 19
when: [regular]
status: lean
lean: TopologyByExample.EscapingTraces.Data.sigma_compact_iff
---
## Statement

The extension $Y$ is
[$\sigma$-compact](../../../properties/sigma-compact.md)
if and only if $X$ is compact.

## Proof

*Sufficiency.* The extension is [compact](compact.md).

*Necessity.* A $\sigma$-compact space is
[Lindelöf](../../../theorems/sigma-compact-implies-lindelof.md),
which [forces compactness of $X$](lindelof.md). $\blacksquare$
