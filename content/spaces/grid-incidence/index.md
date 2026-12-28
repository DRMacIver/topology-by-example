---
name: The grid incidence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GridIncidence.Space
  module: TopologyByExample.Spaces.GridIncidence
forms:
  subject: the grid incidence space
---
## Definition

Call a subset $A$ of the grid $\mathbb N\times\mathbb N$ a vertex if
it has finite intersection with all but finitely many columns
$\{i\}\times\mathbb N$. In particular, each column is a vertex, as is
the graph of each function $\mathbb N\to\mathbb N$.

The points of the space are the nonempty finite families of vertices
having a common grid point. Open sets are upward closed under inclusion
of families. Write $\uparrow s$ for the least open neighbourhood of $s$.

## Description

The space has a [point-finite base](point-finite-base.md). It is
[weakly compact-bounded](weakly-compact-bounded.md) but not
[compact-bounded](compact-bounded.md).
