---
name: The twin rays with common lower points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwinRays.Space
  module: TopologyByExample.Spaces.TwinRays
forms:
  subject: the twin rays with common lower points
---
## Definition

Take two disjoint chains
$$
a_0<a_1<\cdots,\qquad b_0<b_1<\cdots
$$
with no comparisons between them. Add incomparable minimal points
$v_n$ for $n\in\mathbb N$, with $v_n<a_m$ and $v_n<b_m$ exactly
when $n\le m$. Give the resulting order the upper set topology.

## Description

The space is [path connected](path-connected.md) and has a
[point-finite base](point-finite-base.md). Its
[first homology group](results/first-homology.md) is not finitely generated,
although it has only
[countably many regular open sets](countably-many-regular-open-sets.md).
