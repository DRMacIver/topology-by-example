---
name: 'Closed compact neighbourhoods in countably metacompact collectionwise Hausdorff $T_0$ spaces with a countable dispersion set'
kind: implication
hypotheses: [collectionwise-hausdorff, t0, has-countable-dispersion-set, countably-metacompact, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.local_dispersion_countable
---
## Statement

Let $X$ be a [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [countably metacompact](../properties/countably-metacompact.md),
it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point [specialises to a closed point](dispersion-closed-specialisation.md).
The [countable exceptions criterion](collectionwise-hausdorff-countable-exceptions-compact-closures.md)
therefore gives compact closure to each compact neighbourhood.
Its interior is an open neighbourhood with compact closure. $\blacksquare$
