---
name: One-point space
aliases: [singleton, the point]
cross_ids:
  pi-base: S000162
construction: base
lean:
  type: Unit
  module: Mathlib.Topology.Order
---
## Definition

The set $\{\ast\}$ with its only topology, $\{\emptyset, \{\ast\}\}$.

## Description

The one-point space has every property in slice S1, so it is the slice's
**top space**: it witnesses the all-true row. (The empty space has the same row;
we use the point because sums with it are not trivial and it is the usual
choice.) The book has no separate example for it (its Example 1, the finite
discrete topology, is a family that includes it).
