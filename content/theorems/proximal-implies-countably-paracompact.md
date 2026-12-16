---
name: 'Countable paracompactness from the proximal game'
kind: implication
hypotheses: [proximal]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.ProximalSpace.countablyParacompact
cross_ids:
  pi-base: [T000708]
---
## Statement

Every proximal space is countably paracompact.

## Proof

The unit interval is [proximal](pseudometrizable-implies-proximal.md).
Thus the [product](product-proximal.md) of the space with the unit
interval is proximal, hence [collectionwise normal](proximal-implies-collectionwise-normal.md)
and therefore normal. Dowker’s criterion gives countable paracompactness.
$\blacksquare$
