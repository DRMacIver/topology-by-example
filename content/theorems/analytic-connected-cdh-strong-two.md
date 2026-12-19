---
name: Connected regular analytic countable dense homogeneous spaces are strongly 2-homogeneous
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, regular, polish, connected, strongly-2-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.connected_strongly_two
---
## Statement

Every connected regular [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space which is a continuous image of a Polish space is
[strongly $2$-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

The space is separable, so [homogeneity of components](separable-cdh-homogeneous-components.md)
gives homogeneity if it is nonempty. The empty case is vacuous.
The [criterion for strong $2$-homogeneity](analytic-cdh-strong-two.md)
now applies. $\blacksquare$
