---
name: Homeomorphism fixed-point property
aliases: [fixed-point property for homeomorphisms]
role: secondary
lean: TopologyByExample.HomeomorphismFixedPointProperty X
lean_invariant: TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff
forms:
  noun: the homeomorphism fixed-point property
  predicate: has the homeomorphism fixed-point property
  negation: does not have the homeomorphism fixed-point property
  plural: have the homeomorphism fixed-point property
  plural_negation: do not have the homeomorphism fixed-point property
---
## Definition

A space $X$ has the **homeomorphism fixed-point property** if every
autohomeomorphism $h \colon X \to X$ has a fixed point, that is, a point
$x \in X$ with $h(x) = x$.

Every space with the [fixed-point property](fixed-point-property.md) has the
homeomorphism fixed-point property, and every nonempty [rigid](rigid.md) space
has the homeomorphism fixed-point property. The empty space fails the property
because the empty autohomeomorphism has no point to fix.
