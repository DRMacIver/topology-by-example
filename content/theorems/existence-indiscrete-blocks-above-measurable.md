---
name: Homogeneous partition spaces of size at least a measurable cardinal
kind: general
concerns:
  properties: [partition-topology, homogeneous, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_blocks
---
## Statement

If a measurable cardinal exists, then for every nonempty set $B$ there is a set $A$ of
[cardinality at least some measurable cardinal](../properties/below-measurable.md) such that the following two products are
[homogeneous](../properties/homogeneous.md) spaces with a [partition topology](../properties/partition-topology.md), also of cardinality at
least some measurable cardinal:

* the product of $B$ with the discrete topology and $A$ with the indiscrete topology;
* the product of $A$ with the discrete topology and $B$ with the indiscrete topology.

## Proof

Let $A$ be a set of measurable cardinality. Every permutation of a discrete or an indiscrete space is a homeomorphism, so these spaces are
homogeneous, and both topologies are partition topologies. [Homogeneity](product-homogeneous.md) and
[partition topologies](product-partition-topology.md) are preserved by products. Since $B$ is nonempty, there is an injection of $A$ into each
product. $\blacksquare$
