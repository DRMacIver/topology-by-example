---
name: Duplicate with uncountable fibres of the compactified Ψ-space of all binary branches
construction:
  operator: uncountable-duplicate
  args: [compact-psi-full-tree]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UncountableDuplicate.Space (OnePoint TopologyByExample.PsiPartitions.FullTree.Ground)
  module: TopologyByExample.Operators.UncountableDuplicate
forms:
  subject: the duplicate with uncountable fibres of the compactified Ψ-space of all binary branches
---
## Definition

Take the [duplicate with uncountable fibres](../../operators/uncountable-duplicate.md)
of [the compactified Ψ-space of all binary branches](../compact-psi-full-tree/index.md).
For every point $x$ adjoin isolated points $d(x,r)$ indexed by $r\in\mathbb R$.
At $x$ take an open neighbourhood in the original space, include all
the leaves over it and then delete finitely many leaves. These sets
form a neighbourhood base.
