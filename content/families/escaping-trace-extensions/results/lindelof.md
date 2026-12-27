---
name: 'Lindelöf extensions of regular spaces'
order: 18
when: [regular]
status: lean
lean: TopologyByExample.EscapingTraces.Data.lindelof_iff
---
## Statement

The extension $Y$ is [Lindelöf](../../../properties/lindelof.md)
if and only if $X$ is compact.

## Proof

*Sufficiency.* The extension is [compact](compact.md), so every
open cover has a finite subcover.

*Necessity.* The extension is [regular](../values/regular.md).
A regular Lindelöf space is
[paracompact](../../../theorems/regular-lindelof-implies-paracompact.md),
which [forces compactness of $X$](paracompact.md). $\blacksquare$
