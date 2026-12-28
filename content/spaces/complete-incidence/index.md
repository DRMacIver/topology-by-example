---
name: The complete incidence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompleteIncidence.Space
  module: TopologyByExample.Spaces.CompleteIncidence
forms:
  subject: the complete incidence space
---
## Definition

Take a vertex $v_x$ for each $x\in\mathbb R$ and an edge $e_{xy}$
for each ordered pair $(x,y)$ of reals, allowing $x=y$. A set is
open if it contains every edge with at least one endpoint in the set.
In particular, every edge is isolated.

## Description

The space is [submaximal](submaximal.md) and has a
[point-finite base](point-finite-base.md), but it has no
[σ-disjoint base](sigma-disjoint-base.md).
