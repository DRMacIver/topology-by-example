---
name: 'The graph can be chosen'
order: 1
status: lean
lean: TopologyByExample.SequenceApex.exists_selection
---
## Statement

There is a simultaneous choice of the entries
[in the definition](../index.md) with their occupied and reserved
labels disjoint across choices.

## Proof

The strip and its one-point compactification are second countable,
so each has at most $\mathfrak c$ open sets. Both spaces also have
cardinality $\mathfrak c$. Taking pairs or sequences gives at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ possibilities, even after
including the repetition parameter.

For each required choice the acceptable pairs of an entry and a
reserved label can avoid any prescribed set of fewer than
$\mathfrak c$ labels. The
[distinct label selection](../../../theorems/distinct-labels-reserving-one.md)
applies. When no extra reservation is specified one may reserve
the occupied label. $\blacksquare$
