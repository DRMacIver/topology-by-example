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

## Conventions

- Some authors call a linear order *complete* (or *Dedekind complete*) when
  every nonempty subset bounded above has a least upper bound, without
  requiring a least or greatest element.
