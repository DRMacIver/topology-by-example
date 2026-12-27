---
name: Toronto space with at most ℵ₁ deletions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DeletionToronto.Second
  module: TopologyByExample.Spaces.AlephOneDeletionToronto
forms:
  subject: the Toronto space with at most ℵ₁ deletions
---
## Definition

On the ordinal $\omega_3$ give each $x$ the neighbourhood base
$$[0,x]\setminus F,\qquad x\notin F,\quad |F|\leq\aleph_1.$$
Thus the isolated points are exactly the ordinals below
$\omega_2$. Below this ordinal one can delete every predecessor.
At or above it there are too many predecessors.

## Description

This [Toronto](toronto.md) space is a [scattered](scattered.md)
[$T_1$](t1.md) [$P$-space](p-space.md) that is neither
[Hausdorff](t2.md) nor [locally ccc](locally-ccc.md).
It is neither [locally Lindelöf](locally-lindelof.md)
nor [functionally countable](functionally-countable.md), and
it fails to have [countable extent](countable-extent.md).
