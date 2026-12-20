---
name: Components inherit countable dense homogeneity
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.cdh_component
references:
  - {source: hevessy-2024-cdh, locator: 'Theorem 2.6', note: 'The component and homogeneity results are attributed there to Fitzpatrick and Lauer.'}
---
## Statement

Each component of a separable
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space is countable dense homogeneous.

## Proof

A singleton has this property directly. Every component with at least
two points is [open](separable-cdh-clopen-components.md), and its
images under self-homeomorphisms are components, hence equal or
disjoint. Apply the [inheritance result for open sets with disjoint
translates](separable-cdh-open-block.md). $\blacksquare$
