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
