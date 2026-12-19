---
name: A measurable cardinal bound from meta-Lindelöfness and small closed discrete sets
kind: implication
hypotheses: [meta-lindelof, ~closed-discrete-continuum, gdelta-points]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.of_gdelta_meta
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) and
[no closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

For any open cover, repeat a point-countable open refinement at every
stage of the [countable order criterion](gdelta-countable-order-below-measurable.md).
$\blacksquare$
