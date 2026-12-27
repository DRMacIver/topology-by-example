---
name: All compact subsets are countable
aliases: [every compact subset is countable]
role: secondary
counted: false
lean: (TopologyByExample.CompactSetsCountable X)
lean_invariant: TopologyByExample.CompactSetsCountable.invariant
forms:
  noun: only countable compact subsets
  predicate: has only countable compact subsets
  negation: has an uncountable compact subset
  plural: have only countable compact subsets
  plural_negation: have an uncountable compact subset
---
## Definition

A space has **only countable compact subsets** if every
[compact](compact.md) subspace is [countable](countable.md).

## Motivation

These spaces include the [anticompact spaces](../theorems/anticompact-implies-compact-sets-countable.md),
in which every compact subset is finite. In the opposite direction,
[Hausdorffness makes the space punctiform](../theorems/compact-sets-countable-t2-punctiform.md).
For a [submetrizable space](../theorems/submetrizable-no-cantor-compact-sets-countable.md)
the condition amounts to having no [Cantor set](contains-cantor-set.md).
