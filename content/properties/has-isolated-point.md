---
name: Has an isolated point
aliases: []
role: secondary
cross_ids:
  pi-base: P000139
lean: TopologyByExample.HasIsolatedPoint X
lean_invariant: TopologyByExample.Homeomorph.hasIsolatedPoint_iff
forms:
  noun: isolated point
  predicate: has an isolated point
  negation: has no isolated point
  plural: have an isolated point
  plural_negation: have no isolated point
---
## Definition

A point $x$ of a space $X$ is *isolated* if the set $\{x\}$ is open. A space
**has an isolated point** if some point of it is isolated. In particular the
empty space has no isolated point.

## Motivation

An isolated point is one at which the topology is discrete. Every nonempty [scattered](scattered.md) space has one, and a [homogeneous](homogeneous.md) space with one is [discrete](../theorems/homogeneous-has-isolated-point-implies-discrete.md), whereas the [real line](../spaces/real-line/index.md) and the [Cantor set](../spaces/cantor-set/index.md) have none. A single isolated point has a global consequence, since a space with an isolated point is of [second category](../theorems/isolated-point-implies-second-category.md).
