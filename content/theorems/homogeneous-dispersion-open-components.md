---
name: 'Open components in homogeneous spaces of second category with countable dispersion'
kind: implication
hypotheses: [homogeneous, has-countable-dispersion-set, second-category, ~totally-disconnected]
conclusion: open-components
status: lean
lean: TopologyByExample.DispersionNetwork.openComponents
lean_proof: >-
  @TopologyByExample.DispersionNetwork.openComponents X t h1 h2 h3 h4
---
## Statement

A [homogeneous](../properties/homogeneous.md) space of
[second category](../properties/second-category.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [totally disconnected](../properties/totally-disconnected.md) or has
[open components](../properties/open-components.md).

## Proof

If a component contains two points, the space is
[covered by countably many components](homogeneous-dispersion-component-cover.md).
These are closed, so one has nonempty interior. By homogeneity every
point is then interior to its own component. $\blacksquare$
