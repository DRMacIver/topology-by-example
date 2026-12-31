---
name: 'Closed compact neighbourhoods in collectionwise Hausdorff $T_0$ spaces with a dispersion point'
kind: implication
hypotheses: [collectionwise-hausdorff, t0, has-dispersion-point, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.local_dispersion_point
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space with a
[dispersion point](../properties/has-dispersion-point.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point [specialises to a closed point](dispersion-point-t0-closed-specialisations.md).
A singleton dispersion set suffices for
[compact sets to have compact closure](collectionwise-hausdorff-countable-exceptions-compact-closures.md).
Take the interior of a compact neighbourhood at each point. $\blacksquare$
