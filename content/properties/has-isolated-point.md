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

Isolated points are the points where a topology is locally discrete, and their presence or absence separates spaces with discrete pockets from spaces that are dense in themselves. Every nonempty [scattered](scattered.md) space has an isolated point, whereas spaces such as the [Cantor set](../spaces/cantor-set/index.md) or the real line have none. In a [$T_1$](t1.md) space, having no isolated points is equivalent to every nonempty open set being infinite.
