---
name: 'Countably compact subspaces'
order: 11
status: lean
lean: TopologyByExample.DiamondRows.Construction.compact_second
---
## Statement

Every countably compact subspace of $X_C^J$ has a countable base.

## Proof

It is [Lindelöf](../values/hereditarily-lindelof.md), hence compact.
The [separating columns](../values/submetrizable.md) give a continuous
injection into a countable product of two-point spaces. On the compact
subspace this is an embedding since the target is Hausdorff.
$\blacksquare$
