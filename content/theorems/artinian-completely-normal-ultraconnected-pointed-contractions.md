---
name: Pointed contractions of completely normal ultraconnected Artinian spaces
kind: implication
hypotheses: [artinian, completely-normal, ultraconnected]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.PointedContractions.of_artinian_completely_normal
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[ultraconnected](../properties/ultraconnected.md)
[Artinian space](../properties/artinian.md) admits
[pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

The space is [Alexandrov](artinian-implies-alexandrov.md). With any
chosen basepoint, each other point has a
[greatest common lower bound with the basepoint](artinian-completely-normal-ultraconnected-greatest-lower-bounds.md)
in the specialisation preorder. This gives a
[contraction fixing the basepoint](alexandrov-pointed-contraction-from-greatest-lower-bounds.md).
$\blacksquare$
