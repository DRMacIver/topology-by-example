---
name: 'Countably compact subspaces'
order: 7
status: lean
lean: TopologyByExample.DelayedRows.Construction.compact_second
---
## Statement

Every countably compact subspace of $X_C^J$ has a countable base.

## Proof

The subspace is [Lindelöf](../values/hereditarily-lindelof.md)
and therefore compact. The [separating columns](../values/submetrizable.md)
give a continuous injection into a second countable Hausdorff
space. On a compact subspace this is an embedding. $\blacksquare$
