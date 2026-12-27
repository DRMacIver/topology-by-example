---
name: Completely Baire
aliases: [hereditarily Baire, totally nonmeagre]
role: secondary
counted: false
lean: (TopologyByExample.CompletelyBaire X)
lean_invariant: TopologyByExample.CompletelyBaire.invariant
forms:
  adjective: completely Baire
  predicate: is completely Baire
  negation: is not completely Baire
  plural: are completely Baire
  plural_negation: are not completely Baire
---
## Definition

A space is **completely Baire** if every closed subspace is a
[Baire space](baire.md).

## Motivation

A [completely metrizable space](../theorems/completely-metrizable-implies-completely-baire.md)
satisfies this stronger form of the Baire category theorem.
The property also passes to [$G_\delta$ subspaces](../theorems/completely-baire-gdelta.md).
[Scattered spaces](../theorems/scattered-implies-completely-baire.md) are
completely Baire, and in a
[locally countable $T_D$ space](../theorems/completely-baire-td-locally-countable-scattered.md)
the converse holds.
