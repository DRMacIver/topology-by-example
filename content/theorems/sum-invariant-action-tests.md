---
name: Homeomorphisms of sums with invariant summands
kind: general
concerns: {properties: [rigid, finite-homeomorphism-group, countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group, homeomorphism-fixed-point-property, nontrivial-point-stabilizers]}
status: lean
lean: TopologyByExample.HomeoGroups.sum_action_tests
---
## Statement

Suppose all homeomorphisms of $X\sqcup Y$ preserve the summands.

* The homeomorphism group of the sum is trivial, finite, countable,
  abelian or torsion exactly when both groups have the corresponding
  property.
* The sum has the [homeomorphism fixed-point
  property](../properties/homeomorphism-fixed-point-property.md)
  exactly when at least one summand does.
* The sum has a point with [trivial
  stabilizer](../properties/nontrivial-point-stabilizers.md) exactly
  when one summand has such a point and the other is rigid.

## Proof

Restriction to the summands identifies the homeomorphism group with
the direct product, since any pair of homeomorphisms gives one of
the sum. Each factor embeds in the product, and all five group
properties pass to binary products. In the torsion case, a common
multiple of the two orders kills the pair.

A pair acts without fixed points precisely when both maps do.
The stabilizer of a point is the product of its stabilizer in its
own summand and the entire group of the other summand.
$\blacksquare$
