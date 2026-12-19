---
name: A measurable cardinal bound from submetacompactness and small closed discrete sets
kind: implication
hypotheses: [submetacompact, ~closed-discrete-continuum, gdelta-points]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.of_gdelta_submeta
---
## Statement

Every [submetacompact](../properties/submetacompact.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) and
[no closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Submetacompactness gives a sequence of open refining covers in which
each point has finite order at some stage. In particular the
[countable order criterion](gdelta-countable-order-below-measurable.md)
applies. $\blacksquare$
