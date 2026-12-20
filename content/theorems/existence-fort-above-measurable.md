---
name: An almost discrete Eberlein compact space of size at least a measurable cardinal
kind: general
concerns:
  properties: [almost-discrete, eberlein-compact, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_fort
---
## Statement

If a measurable cardinal exists, there is an [almost discrete](../properties/almost-discrete.md)
[Eberlein compact](../properties/eberlein-compact.md) space of
[cardinality at least some measurable cardinal](../properties/below-measurable.md).

## Proof

Take the one-point compactification of a discrete set $D$ of measurable
cardinality. Its added point is the only nonisolated point, since its
neighbourhoods contain all but finitely many points of $D$.

Map each $d\in D$ to the corresponding unit vector in $c_0(D)$ with
the topology of pointwise convergence, and the added point to zero.
The map is continuous because each coordinate is the indicator of a
clopen singleton. It is injective, hence an embedding by compactness
and Hausdorffness. $\blacksquare$
