---
name: Contains a Cantor set
aliases: [contains a copy of Cantor space]
role: secondary
counted: false
lean: (TopologyByExample.ContainsCantorSet X)
lean_invariant: TopologyByExample.ContainsCantorSet.invariant
forms:
  noun: a copy of the Cantor set
  predicate: contains a Cantor set
  negation: contains no Cantor set
  plural: contain a Cantor set
  plural_negation: contain no Cantor set
---
## Definition

A space **contains a Cantor set** if it has a subspace homeomorphic
to the [Cantor set](../spaces/cantor-set/index.md), equivalently if the
product $\{0,1\}^{\mathbb N}$ of discrete pairs embeds in it.

## Motivation

Such a copy is [compact and uncountable](../theorems/contains-cantor-set-uncountable-compact.md).
Every [uncountable Polish space](../theorems/uncountable-polish-contains-cantor-set.md)
contains one. So does every [uncountable productively Lindelöf metrizable space](../theorems/productively-lindelof-metrizable-cantor.md).
