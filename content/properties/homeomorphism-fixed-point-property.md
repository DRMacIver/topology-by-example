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

The homeomorphism fixed-point property weakens the [fixed-point property](fixed-point-property.md) from arbitrary continuous self-maps to autohomeomorphisms, measuring how strongly the topology constrains global symmetries of a space. Every nonempty [rigid](rigid.md) space satisfies it trivially, whereas any [homogeneous](homogeneous.md) space with at least two points fails it because a homeomorphism can move any given point to another. It is therefore useful for distinguishing spaces that admit fixed-point-free symmetries from those whose homeomorphism groups are forced to fix points.
