---
name: R₀ spaces with the homeomorphism fixed-point property have a closed point
kind: implication
hypotheses: [r0, homeomorphism-fixed-point-property]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.HomeoGroups.hasClosedPoint_of_r0_hfpp
---
## Statement

Every [R₀](../properties/r0.md) space with the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
[has a closed point](../properties/has-closed-point.md).

## Proof

In an R₀ space the closure of a singleton consists of all points with
the same open neighbourhoods. If no point were closed, each of these
classes would have at least two elements. Choose a
[fixed-point-free permutation](discrete-hfpp-implies-subsingleton.md)
on each class. Together they give a fixed-point-free homeomorphism,
since every open set is a union of classes. $\blacksquare$
