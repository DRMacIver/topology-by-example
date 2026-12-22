---
name: Countably many continuous self-maps
aliases: []
role: secondary
cross_ids:
  pi-base: P000138
lean: TopologyByExample.CountableEndomorphisms X
lean_invariant: TopologyByExample.Homeomorph.countableEndomorphisms_iff
forms:
  noun: countably many continuous self-maps
  predicate: has countably many continuous self-maps
  negation: has uncountably many continuous self-maps
  plural: have countably many continuous self-maps
  plural_negation: have uncountably many continuous self-maps
---
## Definition

A space $X$ has **countably many continuous self-maps** if the set of
continuous functions $X \to X$ is finite or countably infinite.

## Motivation

Since every constant map $X \to X$ is continuous, any space with countably many continuous self-maps must be [countable](countable.md), and the property measures topological rigidity: spaces with few continuous self-maps have topologies so constrained that almost no functions are continuous. While finite spaces always satisfy it, constructing infinite [Hausdorff](t2.md) spaces with only countably many continuous self-maps—such as Cook continua in the uncountable setting or rigid countable spaces—requires careful control of convergence and connectedness.
