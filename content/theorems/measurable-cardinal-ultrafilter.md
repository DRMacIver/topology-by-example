---
name: 'Measurability gives a free countably complete ultrafilter'
kind: general
concerns:
  properties: [below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.MeasurableSize.not_below
---
## Statement

A set of measurable cardinality carries a free countably complete ultrafilter.

## Proof

Let $\kappa$ be its cardinality. A free ultrafilter witnessing measurability is closed
under intersections of fewer than $\kappa$ members. Since $\kappa$ is uncountable, this
includes countable intersections. $\blacksquare$
