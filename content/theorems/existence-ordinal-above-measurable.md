---
name: A compact ordinal space of size at least a measurable cardinal
kind: general
concerns:
  properties: [ordinal-space, compact, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_ordinal
---
## Statement

If a measurable cardinal exists, there is a [compact](../properties/compact.md)
[ordinal space](../properties/ordinal-space.md) of
[cardinality at least some measurable cardinal](../properties/below-measurable.md).

## Proof

Well order a set of measurable size, adjoin a greatest element and use the
order topology. Given an open cover, suppose $x$ is the least element such
that the initial segment through $x$ has no finite subcover. A cover member
containing $x$ covers a final segment of this interval. Either it covers
the whole interval or it covers $(y,x]$ for some $y<x$. In the latter
case a finite subcover through $y$ completes the cover, a contradiction.
In particular the segment through the greatest element has a finite
subcover. $\blacksquare$
