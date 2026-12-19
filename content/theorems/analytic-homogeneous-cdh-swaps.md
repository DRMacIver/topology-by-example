---
name: Homogeneous regular analytic countable dense homogeneous spaces are bihomogeneous
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, regular, polish, homogeneous, bihomogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.bihomogeneous
---
## Statement

Every [homogeneous](../properties/homogeneous.md) regular
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space which is a continuous image of a Polish space is
[bihomogeneous](../properties/bihomogeneous.md).

## Proof

By homogeneity any two points lie in one orbit. Thus
[they can be interchanged](analytic-cdh-orbit-swaps.md). $\blacksquare$
