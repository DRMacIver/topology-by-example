---
name: 'Separable subspaces and countable π-character'
order: 6
status: lean
lean: TopologyByExample.DelayedRows.Construction.subspaces
---
## Statement

For a subspace of $X_C^J$ the following conditions are equivalent.

* It is [second countable](../../../properties/second-countable.md).
* It has [countable $\pi$-character](../../../properties/countable-pi-character.md).
* It is [separable](../../../properties/separable.md).

## Proof

A countable base gives both other properties. Conversely a
subspace of countable $\pi$-character uses only countably many
columns in each projection by the [column bound](columns.md)
and [hereditary Lindelöfness](../values/hereditarily-lindelof.md).

For a separable subspace take a countable dense set. Its points
together use only countably many columns. No further column can
occur in the closure, since the value at each position is continuous.

In either case restrict all the rows to the union of those
countably many columns over the countably many factors. This
embeds the subspace into a countable product of two-point spaces,
as extending by zero gives the continuous inverse on the image.
$\blacksquare$
