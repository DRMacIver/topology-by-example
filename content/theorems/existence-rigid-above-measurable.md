---
name: A rigid space of size at least a measurable cardinal
kind: general
concerns:
  properties: [rigid, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_rigid
---
## Statement

If a measurable cardinal exists, there is a [rigid](../properties/rigid.md)
space of [cardinality at least some measurable cardinal](../properties/below-measurable.md).

## Proof

Well order a set of measurable cardinality and take its upper sets as
the open sets. The order can be read from the topology. Indeed,
$x\le y$ if and only if every open set containing $x$ contains $y$,
since the upper ray starting at $x$ is open. Every homeomorphism is
therefore an order automorphism. A least moved point could move neither
downwards, since its image would be fixed, nor upwards, since its
preimage would then be a smaller moved point. $\blacksquare$
