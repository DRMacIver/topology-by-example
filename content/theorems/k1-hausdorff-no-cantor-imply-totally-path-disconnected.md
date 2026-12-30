---
name: 'Paths in $k_1$-Hausdorff spaces without Cantor sets'
kind: implication
hypotheses: [k1-hausdorff, ~contains-cantor-set]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ContainsCantorSet.totallyPathDisconnected_of_kOneHausdorff
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space containing
no [Cantor set](../properties/contains-cantor-set.md) is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The image of a path is compact and therefore Hausdorff. It contains
no Cantor set, so it is
[totally path disconnected](no-cantor-t2-totally-path-disconnected.md).
Viewing the path as a map into its image shows that its endpoints
coincide. $\blacksquare$
