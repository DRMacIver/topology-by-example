---
name: 'Density of each colour'
order: 3
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.dense
---
## Statement

A Bernstein set $X$ in a Polish space without isolated points is dense.

## Proof

Each nonempty open set contains the closure of a smaller nonempty open set.
The latter open set is uncountable, since singletons are nowhere dense
and the ambient space is [Baire](../../../theorems/completely-metrizable-implies-baire.md).
Its closure therefore meets $X$. $\blacksquare$
