---
name: There is no nonempty compact set of countable character
status: lean
lean: TopologyByExample.ColourGraph.no_compact_character
order: 30
---
## Statement

No nonempty compact subset of the graph has countable character.

## Proof

Since [all countable subsets are closed](../countable-sets-closed.md),
such a compact set would [give an isolated point](../../../theorems/countable-sets-closed-compact-character-isolated.md).
But every open rectangle meeting the graph meets it in every colour
in the rectangle's vertical interval, by
[density of the colours](dense-colours.md). Such an interval can
never be a singleton. $\blacksquare$
