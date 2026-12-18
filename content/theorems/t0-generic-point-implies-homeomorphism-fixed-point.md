---
name: Every homeomorphism of a T₀ space fixes its generic point
kind: implication
hypotheses: [t0, has-generic-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HasGenericPoint.fixedPoint_of_t0
---
## Statement

Every [T₀](../properties/t0.md) space with a
[generic point](../properties/has-generic-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Any two generic points belong to precisely the same open sets, namely all
the nonempty ones. In a T₀ space they must coincide. Since homeomorphisms
preserve density, every homeomorphism fixes this unique point. $\blacksquare$
