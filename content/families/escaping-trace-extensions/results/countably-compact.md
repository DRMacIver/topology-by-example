---
name: 'Countable compactness for Lindelöf spaces'
order: 23
when: [lindelof]
status: lean
lean: TopologyByExample.EscapingTraces.Data.countably_compact_iff
---
## Statement

The extension $Y$ is [countably compact](../../../properties/countably-compact.md)
if and only if $X$ is compact.

## Proof

*Sufficiency.* The extension is [compact](compact.md).

*Necessity.* The [closed copy of $X$](embedding.md) is countably
compact by adding its open complement to covers.
A Lindelöf countably compact space is
[compact](../../../theorems/lindelof-countably-compact-implies-compact.md). $\blacksquare$
