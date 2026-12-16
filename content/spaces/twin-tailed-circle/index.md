---
name: Twin-tailed circle
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwinTailedCircle
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the twin-tailed circle
---
## Definition

Take a circle and two disjoint copies of $[0,1]$. Identify the two copies of $0$
with two antipodal points of the circle, one for each copy. The **twin-tailed circle** is the
resulting quotient space.

## Description

The graph is [compact](compact.md) and [path connected](path-connected.md).
Collapsing the tails preserves the homotopy type of the circle and gives
[vanishing Euler characteristic](euler-characteristic-zero.md).
The tips prevent [homogeneity](homogeneous.md), but a half-turn still moves
[every point](homeomorphism-fixed-point-property.md). With just one tail,
every homeomorphism of the [tadpole](../tadpole/index.md) fixes its
[branch point](../tadpole/homeomorphism-fixed-point-property.md).
