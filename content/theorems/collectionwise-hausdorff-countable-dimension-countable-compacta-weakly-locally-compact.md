---
name: 'Closed compact neighbourhoods in countably metacompact collectionwise Hausdorff $T_0$ spaces of countable dimension with countable compact subsets'
kind: implication
hypotheses: [collectionwise-hausdorff, weakly-locally-compact, compact-sets-countable, t0, countably-metacompact, countable-dimensional]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.local_countable
lean_proof: >-
  @TopologyByExample.CollectionwiseHausdorffSpace.local_countable X t h1 h2 h3
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_dimension_points X t h4 h5 h6)
---
## Statement

Suppose a [countably metacompact](../properties/countably-metacompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space of
[countable dimension](../properties/countable-dimensional.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).
If it is [weakly locally compact](../properties/weakly-locally-compact.md),
then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point [specialises to a closed point](t0-countably-metacompact-countable-dimensional-closed-point.md).
A compact neighbourhood is countable, so
[its closure is compact](collectionwise-hausdorff-countable-exceptions-compact-closures.md).
The closure of its interior is therefore compact as well. $\blacksquare$
