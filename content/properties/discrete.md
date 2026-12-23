---
name: Discrete
aliases: []
cross_ids:
  steen-seebach: discrete
  pi-base: P000052
  mathlib: DiscreteTopology
lean: DiscreteTopology X
lean_invariant: TopologyByExample.Homeomorph.discreteTopology_iff
forms:
  adjective: discrete
  predicate: is discrete
  negation: is not discrete
  plural: are discrete
  plural_negation: are not discrete
---
## Definition

A space $X$ is **discrete** if every subset of $X$ is open.

Equivalently, every singleton $\{x\}$ is open, since every set is the union of
its singletons.

## Motivation

The discrete topology is the finest topology on a set, and every function from a discrete space is continuous. Every discrete space is [completely metrizable](../theorems/discrete-implies-completely-metrizable.md) and [ultraparacompact](../theorems/discrete-implies-ultraparacompact.md), so its separation and covering behaviour is as good as possible. What remains to be determined is governed by its cardinality: a [compact discrete space is finite](../theorems/discrete-compact-implies-finite.md), and a [Lindelöf discrete space is countable](../theorems/discrete-countable-extent-implies-countable.md).
