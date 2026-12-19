---
name: Homogeneity of each component in a separable countable dense homogeneous space
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.homogeneous_component
references:
  - {source: hevessy-2024-cdh, locator: 'Theorems 2.6 and 2.11', note: 'The component and homogeneity results are attributed there to Fitzpatrick and Lauer.'}
---
## Statement

Every component of a separable
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space is [homogeneous](../properties/homogeneous.md).

## Proof

The [finite stabiliser result](separable-cdh-finite-motions.md)
with no points fixed matches any two points in the same component
by a homeomorphism. It preserves that component and restricts to a
self-homeomorphism of it. $\blacksquare$
