---
name: Duplicate with uncountable fibres of the double arrow space
construction:
  operator: uncountable-duplicate
  args: [double-arrow]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UncountableDuplicate.Space TopologyByExample.DoubleArrow
  module: TopologyByExample.Operators.UncountableDuplicate
forms:
  subject: the duplicate with uncountable fibres of the double arrow space
---
## Definition

Take the [duplicate with uncountable fibres](../../operators/uncountable-duplicate.md)
of [the double arrow space](../double-arrow/index.md).
For every point $x$ adjoin isolated points $d(x,r)$ indexed by $r\in\mathbb R$.
At $x$ take an open neighbourhood in the original space, include all
the leaves over it and then delete finitely many leaves. These sets
form a neighbourhood base.
