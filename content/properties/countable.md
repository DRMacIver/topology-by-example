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

Countability is the simplest cardinality bound beyond [finiteness](finite.md), and it already forces several covering and density properties: every countable space is [separable](separable.md) and [Lindelöf](lindelof.md) regardless of its topology. At the same time, countable spaces can still exhibit rich topological pathology, such as failing to be first-countable, regular, or connected while remaining T₂. They therefore provide some of the most accessible counterexamples in general topology.
