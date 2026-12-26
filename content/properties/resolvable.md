---
name: Resolvable
aliases: [2-resolvable]
role: secondary
counted: false
lean: (TopologyByExample.ResolvableSpace X)
lean_invariant: TopologyByExample.ResolvableSpace.invariant
forms:
  adjective: resolvable
  predicate: is resolvable
  negation: is irresolvable
  plural: are resolvable
  plural_negation: are irresolvable
---
## Definition

A space $X$ is **resolvable** if it has two disjoint dense subsets.

Equivalently, there is a subset $A$ such that $A$ and $X\setminus A$ are
both dense. Indeed, the complement of either of two disjoint dense sets
contains the other. The empty space is [resolvable](../theorems/empty-implies-resolvable.md).

## Motivation

Two dense sets cannot be disjoint if the space has an
[isolated point](../theorems/resolvable-implies-no-isolated-point.md).
Another obstruction in a nonempty space is
[submaximality](../theorems/resolvable-submaximal-implies-empty.md).
A [product with a resolvable factor](../theorems/product-resolvable-factor.md)
is always resolvable.
