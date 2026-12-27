---
name: 'Separable subspaces have countable bases'
order: 6
status: lean
lean: TopologyByExample.SparseCube.Model.second
---
## Statement

Every separable subspace of the function group is second countable.

## Proof

Take a countable dense set in the subspace. In
[difference coordinates](coordinates.md) its supports have countable
union. All other coordinates vanish also on its closure, since the
identity is closed. The subspace therefore embeds in a countable
product of second countable spaces. $\blacksquare$
