---
name: 'The entries can be chosen with distinct labels, none reserved by another entry'
order: 1
status: lean
lean: TopologyByExample.SequenceApex.exists_selection
---
## Statement

In the notation of the [definition](../index.md), one entry and one reserved
label can be chosen for every required choice, so that different choices
occupy different labels and no choice occupies a label reserved by another.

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
applies. In the first two families any label may be reserved, for example the
occupied one. $\blacksquare$
