---
name: Duplicate with uncountable fibres of the closed ordinal interval $[0,\omega_1]$
construction:
  operator: uncountable-duplicate
  args: [omega-one-plus-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UncountableDuplicate.Space (OnePoint TopologyByExample.OmegaOne)
  module: TopologyByExample.Operators.UncountableDuplicate
forms:
  subject: the duplicate with uncountable fibres of the closed ordinal interval $[0,\omega_1]$
---
## Definition

Take the [duplicate with uncountable fibres](../../operators/uncountable-duplicate.md)
of [the closed ordinal interval $[0,\omega_1]$](../omega-one-plus-one/index.md).
For every point $x$ adjoin isolated points $d(x,r)$ indexed by $r\in\mathbb R$.
At $x$ take an open neighbourhood in the original space, include all
the leaves over it and then delete finitely many leaves. These sets
form a neighbourhood base.
