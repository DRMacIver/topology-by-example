---
name: 'Finiteness of locally finite open families'
order: 8
status: lean
lean: TopologyByExample.EscapingTraces.Data.locally_finite
---
## Statement

Every locally finite indexed family of nonempty open sets in $Y$
has finite index set.

## Proof

From each member of an infinite such family choose an integer
using [density](../values/separable.md). If only finitely many
integers occur, one lies in infinitely many members. Otherwise
some point has infinitely many chosen integers in every neighbourhood
by [accumulation](accumulation.md). In either case every neighbourhood
of one point meets infinitely many members. $\blacksquare$
