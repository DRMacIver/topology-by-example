---
name: A dyadic space of size at least a measurable cardinal
kind: general
concerns:
  properties: [dyadic, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_dyadic
---
## Statement

If a measurable cardinal exists, there is a [dyadic](../properties/dyadic.md)
space of [cardinality at least some measurable cardinal](../properties/below-measurable.md).

## Proof

For a set $D$ of measurable size take the Cantor cube $\{0,1\}^D$.
This product of compact Hausdorff spaces is compact Hausdorff and is a
continuous image of itself under the identity. The indicator functions
of singletons give an injection of $D$ into the cube. $\blacksquare$
