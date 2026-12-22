---
name: 'Indiscrete spaces of cardinality at least some measurable cardinal'
kind: general
concerns:
  properties: [indiscrete, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_indiscrete_iff
---
## Statement

An [indiscrete](../properties/indiscrete.md) space of cardinality at least some
measurable cardinal exists if and only if a measurable cardinal exists.

## Proof

Given a measurable cardinal, equip a set of that size with the indiscrete topology. Its
underlying set carries a [free countably complete
ultrafilter](measurable-cardinal-ultrafilter.md). Conversely, the [existence of such an
ultrafilter](existence-above-measurable.md) already implies the existence of a
measurable cardinal. $\blacksquare$
