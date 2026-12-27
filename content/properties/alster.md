---
name: Alster
aliases: [Alster property]
role: secondary
counted: false
lean: (TopologyByExample.Alster X)
lean_invariant: TopologyByExample.Alster.invariant
forms:
  adjective: Alster
  predicate: is Alster
  negation: is not Alster
  plural: are Alster
  plural_negation: are not Alster
---
## Definition

A space $X$ is **Alster** if every family $\mathcal G$ of $G_\delta$ sets
that covers each [compact](compact.md) subset by finitely many members
has a countable subfamily covering $X$.

## Motivation

Every [σ-compact space is Alster](../theorems/sigma-compact-implies-alster.md).
In [spaces of countable type](../theorems/alster-countable-type-implies-sigma-compact.md)
the two properties coincide. The Alster condition controls two different
kinds of products. It guarantees that [all products with Lindelöf spaces](../theorems/alster-implies-productively-lindelof.md)
and [the countable power](../theorems/alster-implies-powerfully-lindelof.md)
are Lindelöf.
