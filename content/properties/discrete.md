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

The discrete topology is the finest topology on a set, sitting opposite the [indiscrete](indiscrete.md) topology at the top of the lattice of topologies. Every discrete space is [metrizable](metrizable.md), [totally disconnected](totally-disconnected.md), and satisfies every separation axiom, so discrete spaces serve as the baseline test case for cardinality-dependent properties such as compactness, separability, and Lindelöfness. Moreover, the existence or non-existence of large discrete subspaces is a primary tool for measuring cardinal invariants such as spread and cellularity.
