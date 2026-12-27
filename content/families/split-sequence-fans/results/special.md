---
name: 'Closed discrete special points'
order: 2
status: lean
lean: TopologyByExample.SplitSequences.Data.specials
---
## Statement

The set of tips and limits is closed discrete.
Every subset of it is closed.

## Proof

Its complement is the union of the [open cells](cells.md).
Each special point has a basic tail meeting the special set
only at that point. This gives discreteness, and any subset
is closed in this closed subspace. $\blacksquare$
