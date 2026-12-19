---
name: There are no measurable cardinals
abbreviation: No measurable cardinals
negation: A measurable cardinal exists
consistency: 'Holds in the constructible universe, so is consistent relative to ZFC.'
lean: '∀ Y : Type u, TopologyByExample.BelowMeasurable Y'
references:
  - source: godel-1940
    locator: the constructible universe
    note: consistency of V = L relative to ZFC
  - source: shulman-2008-set-theory
    locator: Section 9
    note: incompatibility of a measurable cardinal with V = L
---
## Statement

**There are no measurable cardinals** if every countably complete
ultrafilter on every set is principal. Equivalently, every set has
[cardinality below every measurable cardinal](../properties/below-measurable.md).
