---
name: A path connected compact Hausdorff space of size at least a measurable cardinal
kind: general
concerns:
  properties: [compact, t2, path-connected, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_cube
---
## Statement

If a measurable cardinal exists, there is a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) [path connected](../properties/path-connected.md)
space of [cardinality at least some measurable cardinal](../properties/below-measurable.md).

## Proof

For a set $D$ of measurable size take the cube $[0,1]^D$. The product
is compact by Tychonoff's theorem and Hausdorff since each factor is.
Line segments are continuous in each coordinate and give paths
between any two points. The indicators of the singletons of $D$
give an injection of $D$ into the cube. $\blacksquare$
