---
name: Fixed points in an ordinal with indiscrete fibres
kind: general
concerns: {properties: [artinian, hereditarily-connected, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.OrdinalFibres.hfpp_iff
---
## Statement

An [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
if and only if at least one fibre is a singleton.

## Proof

[Homeomorphisms preserve each fibre](ordinal-indiscrete-fibres-homeomorphisms.md),
so the point of a singleton fibre is fixed by every homeomorphism.
Conversely, if every fibre has at least two points, choose a
[fixed-point-free permutation](discrete-hfpp-implies-subsingleton.md) of
each one. Taken together, these give a fixed-point-free homeomorphism.
$\blacksquare$
