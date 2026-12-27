---
name: Toronto space with countable deletions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DeletionToronto.First
  module: TopologyByExample.Spaces.CountableDeletionToronto
forms:
  subject: the Toronto space with countable deletions
---
## Definition

On the ordinal $\omega_2$ give each $x$ the neighbourhood base
$$[0,x]\setminus F,\qquad x\notin F,\quad |F|\leq\aleph_0.$$
Thus the isolated points are exactly the ordinals below
$\omega_1$. Below this ordinal one can delete every predecessor.
At or above it there are too many predecessors.

## Description

This [Toronto](toronto.md) space is a [scattered](scattered.md)
[$T_1$](t1.md) [$P$-space](p-space.md) that is neither
[Hausdorff](t2.md) nor [locally ccc](locally-ccc.md).
It is [locally Lindelöf](locally-lindelof.md) and
[functionally countable](functionally-countable.md). It has
[countable extent](countable-extent.md) but fails to be
[Lindelöf](lindelof.md).
