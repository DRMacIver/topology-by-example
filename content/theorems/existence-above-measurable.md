---
name: 'Existence of a set carrying a free countably complete ultrafilter'
kind: general
concerns:
  properties: [below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_not_below_iff
---
## Statement

Some set carries a free countably complete ultrafilter if and only if a measurable
cardinal exists.

## Proof

A [set of measurable cardinality](measurable-cardinal-ultrafilter.md) carries such an
ultrafilter. Conversely, given a set with such an ultrafilter, take a subset of least
cardinality admitting one. Its cardinality is measurable by the [minimality
argument](../properties/below-measurable.md). $\blacksquare$
