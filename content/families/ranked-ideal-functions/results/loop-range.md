---
name: 'Which tuples of loops occur'
order: 16
status: lean
lean: TopologyByExample.SparseCube.Model.projection_range
---
## Statement

The image of the [coordinate injection](loops.md) is the subgroup
of tuples with countable support.

## Proof

A loop uses only countably many coordinates. Conversely, for each
nonidentity entry in a countably supported tuple choose a loop
at zero representing that class. Run loop number $n$ with parameter
$\min(1,(n+1)t)$ and use constant loops elsewhere. At each positive
time all but finitely many loops are back at zero. The coordinate
maps therefore give a loop in the function group. Reparametrization
preserves each based loop class. $\blacksquare$
