---
name: Topology of complements of row-finite sets on $\aleph_\omega$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TorontoRows.Space
  module: TopologyByExample.Spaces.General.Bundle25
forms:
  subject: the topology of complements of row-finite sets on $\aleph_\omega$
---
## Definition

Partition $X$ into rows $D_n$ of cardinalities $\aleph_n$ for
$n\in\mathbb N$. Call a set *row-finite* if it meets each row
in a finite set. Take as closed sets $X$ and the row-finite sets.
These include the empty set and are closed under arbitrary
intersections and finite unions.

## Description

The space is [Toronto](toronto.md). A set [converges](results/convergence.md)
to every point if it meets only finitely many rows, and to no point
otherwise. In particular the space fails
[$\alpha_4$](alpha-4.md).
