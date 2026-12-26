---
name: Countable type
role: secondary
counted: false
lean: (TopologyByExample.CountableTypeSpace X)
lean_invariant: TopologyByExample.CountableTypeSpace.invariant
forms:
  adjective: of countable type
  predicate: is of countable type
  negation: is not of countable type
  plural: are of countable type
  plural_negation: are not of countable type
---
## Definition

A space $X$ is **of countable type** if every [compact](compact.md)
subset of $X$ is contained in a compact set $L$ of countable character
in $X$. This means that $L$ has a countable *outer base*, a family of
open sets containing $L$ such that every open set containing $L$ contains
a member of the family.

## Motivation

In a [pseudometrizable space](../theorems/pseudometrizable-implies-countable-type.md)
every compact set has countable character. In a
[compact space](../theorems/compact-implies-countable-type.md)
the whole space serves as $L$ for every compact set.
The freedom to enlarge a compact set gives a common property of both
classes, which extends to [Čech-complete spaces](../theorems/cech-complete-implies-countable-type.md).
Requiring the enlargement only for singletons gives
[pointwise countable type](pointwise-countable-type.md).
