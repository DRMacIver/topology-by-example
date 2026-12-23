---
name: Has a real TVS topology
aliases: [real topological vector space]
role: secondary
cross_ids:
  pi-base: P000238
lean: TopologyByExample.RealVectorTopologySpace X
lean_invariant: TopologyByExample.Homeomorph.vectorTopology_iff
forms:
  adjective: having a real TVS topology
  predicate: has a real TVS topology
  negation: does not have a real TVS topology
  plural: have real TVS topologies
  plural_negation: do not have real TVS topologies
---
## Definition

A space $X$ **has a real TVS topology** if it admits a real vector space
structure for which addition $X\times X\to X$ and scalar multiplication
$\mathbb R\times X\to X$ are continuous. Negation is then continuous as
multiplication by $-1$. No separation axiom is required.

## Motivation

Spaces that admit a real topological vector space structure form the topological backdrop of functional analysis, where linear operations and convergence interact. Every such space [admits a topological group structure](admits-topological-group-structure.md) under addition and is [contractible](contractible.md) via scalar multiplication, which already rules out most topological spaces. Because no separation axiom is assumed, even indiscrete spaces of suitable cardinality qualify, while adding Hausdorffness forces complete regularity.
