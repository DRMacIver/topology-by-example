---
name: Fixed points and periodicity on an ordinal sum
kind: general
concerns:
  properties: [artinian, homeomorphism-fixed-point-property, finite-homeomorphism-group,
    abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.ArtinianEnds.End.action_properties
---
## Statement

Let $Z+T$ be the [ordinal sum](artinian-ordinal-sum-actions.md)
of two [Artinian](../properties/artinian.md) spaces, with all
points of $Z$ below all points of $T$ in specialisation order.

* The sum has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  if and only if at least one summand does.
* For each of [finiteness](../properties/finite-homeomorphism-group.md),
  [commutativity](../properties/abelian-homeomorphism-group.md)
  and [torsion](../properties/torsion-homeomorphism-group.md),
  the homeomorphism group of the sum has the property if and only
  if both summands' groups do.

## Proof

Every homeomorphism acts [independently on the two summands](artinian-ordinal-sum-actions.md).
It is fixed-point-free precisely when both restrictions are
fixed-point-free. This gives the first assertion since all pairs
of restrictions occur.

The group is a direct product. Each of its factors embeds, giving
necessity in the three remaining assertions. Conversely finiteness
and commutativity pass to a product of two groups, and a pair of
periodic elements has period dividing the product of their periods.
