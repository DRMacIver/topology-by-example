---
name: R₀ spaces with countably many homeomorphisms and no closed point are finite
kind: implication
hypotheses: [r0, countable-homeomorphism-group, ~has-closed-point]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_r0_countableHomeo_noClosed
---
## Statement

An [R₀](../properties/r0.md) space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
and no [closed point](../properties/has-closed-point.md) is
[finite](../properties/finite.md).

## Proof

In an R₀ space the closure of a singleton consists of all points with
the same open neighbourhoods. Thus every such class has at least two
points. Every permutation within one class extends by the identity
to a homeomorphism. An infinite class would therefore give
[uncountably many homeomorphisms](discrete-countable-homeo-implies-finite.md).
Infinitely many classes would do so too, since we could choose one pair
in each class and swap any selection of those pairs independently.
Thus the space is a finite union of finite classes. $\blacksquare$
