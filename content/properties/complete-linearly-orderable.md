---
name: Completely linearly orderable
aliases: [order topology of a complete linear order]
role: secondary
counted: false
lean: "∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder"
lean_invariant: TopologyByExample.Homeomorph.completeLinearlyOrderable_iff
forms:
  adjective: completely linearly orderable
  predicate: is the order topology of a complete linear order
  negation: is not the order topology of any complete linear order
  plural: are order topologies of complete linear orders
  plural_negation: are not order topologies of complete linear orders
---
## Definition

A linear order is *complete* if every subset, including the empty set, has a
least upper bound and a greatest lower bound. In particular a complete linear
order has a least element (the least upper bound of the empty set) and a
greatest element, so the empty order is not complete.

A space $X$ is **completely linearly orderable** if there is a complete linear
order on $X$ whose [order topology](linearly-orderable.md) is the topology of
$X$.

## Motivation

For the topology of a linear order, compactness can be read off from the order. A nonempty space that is [compact and linearly orderable](../theorems/compact-linearly-orderable-implies-complete-linearly-orderable.md) has a complete order, and [conversely](../theorems/complete-linearly-orderable-implies-compact.md). The [unit interval](../spaces/unit-interval/index.md) and the [lexicographically ordered square](../spaces/lexicographic-square/index.md) are examples. When such a space is also connected, it has the [fixed-point property](../theorems/connected-complete-linearly-orderable-implies-fixed-point-property.md).

## Conventions

- Some authors call a linear order *complete* (or *Dedekind complete*) when
  every nonempty subset bounded above has a least upper bound, without
  requiring a least or greatest element.
