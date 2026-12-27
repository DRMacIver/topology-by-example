---
name: 'Disjoint refinements in every subspace'
order: 13
status: lean
lean: TopologyByExample.DiamondRows.Construction.ultra
---
## Statement

Every subspace of $X_C^J$ is ultraparacompact.

## Proof

The subspace inherits a [clopen base](../values/zero-dimensional.md)
and is [Lindelöf](../values/hereditarily-lindelof.md). Refine an open
cover by basic clopen sets and choose a countable subcover. Subtract
from each member the union of its finitely many predecessors. The
remaining sets are clopen and pairwise disjoint and still cover.
$\blacksquare$
