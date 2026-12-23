---
name: Countable
aliases: []
role: main
cross_ids:
  steen-seebach: countable
  pi-base: P000057
  mathlib: Countable
lean: Countable X
lean_invariant: TopologyByExample.Homeomorph.countable_iff
forms:
  adjective: countable
  predicate: is countable
  negation: is not countable
  plural: are countable
  plural_negation: are not countable
---
## Definition

A space $X$ is **countable** if its underlying set is countable, that is, if
there is an injection $X \to \mathbb{N}$. In particular every finite space,
including the empty space, is countable.

## Motivation

A countable space is automatically [separable](../theorems/countable-implies-separable.md), [Lindelöf](../theorems/countable-implies-lindelof.md) and [σ-compact](../theorems/countable-implies-sigma-compact.md), whatever its topology, and it has a [countable network](../theorems/countable-implies-countable-network.md). It need not have good local or separation properties. The [Arens–Fort space](../spaces/arens-fort-space/index.md) is countable but not first countable, and the [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) is countable, connected and not Hausdorff. Countable spaces are therefore a good source of simple counterexamples.
