---
name: Finiteness of the homeomorphism group of an ordinal with indiscrete fibres
kind: general
concerns: {properties: [artinian, countable-homeomorphism-group, finite-homeomorphism-group]}
status: lean
lean: TopologyByExample.OrdinalFibres.size_group
---
## Statement

For an [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
$F_\xi$ the following conditions are equivalent.

1. The [homeomorphism group is finite](../properties/finite-homeomorphism-group.md).
2. The [homeomorphism group is countable](../properties/countable-homeomorphism-group.md).
3. Every fibre is finite and only finitely many fibres have more than one point.

## Proof

The first condition implies the second. Under the second condition,
[only finitely many points have indistinguishable partners](countable-homeomorphism-group-finite-inseparable-points.md).
These are exactly the points in the fibres of size at least two, giving
the third condition.

Conversely, the homeomorphism group is the
[product of the symmetric groups on the fibres](ordinal-indiscrete-fibres-homeomorphisms.md).
Under the third condition all factors are finite and all but finitely many
are trivial, so the product is finite. $\blacksquare$
