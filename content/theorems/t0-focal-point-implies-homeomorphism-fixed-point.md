---
name: Every homeomorphism of a T₀ space fixes its focal point
kind: implication
hypotheses: [t0, has-focal-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HasFocalPoint.fixedPoint_of_t0
---
## Statement

Every [T₀](../properties/t0.md) space with a
[focal point](../properties/has-focal-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The only open set containing a focal point is the whole space. Two such
points would have the same open neighbourhoods, so the T₀ axiom makes
the focal point unique. Every homeomorphism takes a focal point to a focal
point and hence fixes it. $\blacksquare$
