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

## Motivation

This is the [fixed-point property](../theorems/fixed-point-property-implies-hfpp.md) restricted to autohomeomorphisms. It says that a space has no symmetry moving every point. It holds in every nonempty [rigid](rigid.md) space, where the identity is the only autohomeomorphism, and in every [almost discrete](../theorems/almost-discrete-implies-hfpp.md) space, where the non-isolated point is always fixed. It is weaker than the fixed-point property: the [ordinal space $\omega_1$](../spaces/omega-one/index.md) has it, but has a continuous self-map without a fixed point.
