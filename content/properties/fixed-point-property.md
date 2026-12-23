---
name: Fixed-point property
aliases: [has the fixed-point property]
role: secondary
cross_ids:
  pi-base: P000089
lean: TopologyByExample.FixedPointProperty X
lean_invariant: TopologyByExample.Homeomorph.fixedPointProperty_iff
forms:
  noun: the fixed-point property
  predicate: has the fixed-point property
  negation: does not have the fixed-point property
  plural: have the fixed-point property
  plural_negation: do not have the fixed-point property
---
## Definition

A space $X$ has the **fixed-point property** if every continuous map
$f : X \to X$ has a fixed point, that is, a point $x \in X$ with $f(x) = x$.

In particular, every space with the fixed-point property is nonempty and
[connected](connected.md): the empty space fails the property because the empty
self-map has no point to fix, and a disconnected space admits a continuous
self-map swapping two points from complementary open and closed sets.

## Motivation

Fixed-point theorems are used to prove the existence of solutions of equations. This property isolates the spaces for which every continuous self-map has a fixed point. Such a space is [connected](../theorems/fixed-point-property-implies-connected.md) and [T₀](../theorems/fixed-point-property-implies-t0.md). The [unit interval](../spaces/unit-interval/index.md) has the property, and so has every [connected space with a complete linear order](../theorems/connected-complete-linearly-orderable-implies-fixed-point-property.md). It implies the [fixed-point property for homeomorphisms](../theorems/fixed-point-property-implies-hfpp.md), which is weaker: the [ordinal space $\omega_1$](../spaces/omega-one/index.md) has only the latter.
