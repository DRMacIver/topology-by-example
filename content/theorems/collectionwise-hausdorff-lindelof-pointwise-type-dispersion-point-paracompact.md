---
name: 'Collectionwise Hausdorff Lindelöf T₀ spaces of pointwise countable type with a dispersion point are paracompact'
kind: implication
hypotheses: [t0, has-dispersion-point, collectionwise-hausdorff, lindelof, pointwise-countable-type]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompact_dispersion_point
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Lindelöf](../properties/lindelof.md) [$T_0$](../properties/t0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
with a [dispersion point](../properties/has-dispersion-point.md) is
[paracompact](../properties/paracompact.md).

## Proof

Every point [specialises to a closed point](dispersion-point-t0-closed-specialisations.md).
Apply the [paracompactness criterion](collectionwise-hausdorff-lindelof-pointwise-type-paracompact.md). $\blacksquare$
