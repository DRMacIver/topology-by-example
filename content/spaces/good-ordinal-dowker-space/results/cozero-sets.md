---
name: A description of all cozero sets
status: lean
lean: TopologyByExample.ChartOrdinal.cozero_sets
order: 30
---
## Statement

A set $U$ is [cozero](../../../glossary/zero-and-cozero-sets.md) exactly when it is open and either countable
or cocountable.

## Proof

By [eventual constancy](eventual-constancy.md), a cozero set is
bounded or contains a final segment. Conversely every countable set
lies in a countable clopen initial segment. Thus the general
[cozero criterion](../../../theorems/intersecting-closed-sets-cozero.md)
applies, since this space is normal and its uncountable closed
sets intersect. $\blacksquare$
