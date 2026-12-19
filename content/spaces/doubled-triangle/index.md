---
name: Doubled triangle
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubledTriangle
  module: TopologyByExample.Spaces.FiniteGraphProfileExamples
forms:
  subject: the doubled triangle
---
## Definition

The **doubled triangle** has three vertices $A,B,C$, two edges from $A$ to $B$,
two from $A$ to $C$ and one from $B$ to $C$. Take five copies of $[0,1]$ and
identify endpoints bearing the same vertex label, with the quotient topology.

## Description

The doubled triangle is [connected](connected.md) and has [no cut point](has-cut-point.md).
The [theta graph](../theta-graph/index.md) is also [connected](../theta-graph/connected.md)
and has [no cut point](../theta-graph/has-cut-point.md).
Every homeomorphism of the doubled triangle [fixes $A$](homeomorphism-fixed-point-property.md).
The theta graph admits a [fixed-point-free homeomorphism](../theta-graph/homeomorphism-fixed-point-property.md).
