---
name: At most one point
aliases: [subsingleton]
role: secondary
cross_ids:
  pi-base: ~P000125
lean: Subsingleton X
lean_invariant: TopologyByExample.Homeomorph.subsingleton_iff
forms:
  noun: at most one point
  predicate: has at most one point
  negation: has at least two points
  plural: have at most one point
  plural_negation: have at least two points
---
## Definition

A space $X$ **has at most one point** if any two points $x, y \in X$ are equal.
So $X$ is either empty or consists of a single point.

## Motivation

Spaces with at most one point are the degenerate boundary cases of general topology: the empty space and the one-point space. They satisfy almost every separation, compactness, and connectedness axiom vacuously or trivially, which means many theorems about non-trivial structure require the negation of this property as a hypothesis. Tracking it explicitly separates genuine topological phenomena from vacuous edge cases.
