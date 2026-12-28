---
name: Duplicate with uncountable fibres of the compactified maximal increasing ladder space
construction:
  operator: uncountable-duplicate
  args: [compact-stationary-ladders]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UncountableDuplicate.Space (OnePoint TopologyByExample.StationaryLadders.Ground)
  module: TopologyByExample.Operators.UncountableDuplicate
forms:
  subject: the duplicate with uncountable fibres of the compactified maximal increasing ladder space
---
## Definition

Take the [duplicate with uncountable fibres](../../operators/uncountable-duplicate.md)
of [the compactified maximal increasing ladder space](../compact-stationary-ladders/index.md).
For every point $x$ adjoin isolated points $d(x,r)$ indexed by $r\in\mathbb R$.
At $x$ take an open neighbourhood in the original space, include all
the leaves over it and then delete finitely many leaves. These sets
form a neighbourhood base.
