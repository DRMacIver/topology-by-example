---
name: Hausdorff path connected spaces are arc connected
kind: implication
hypotheses: [t2, path-connected]
conclusion: arc-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_t2_pathPreconnected
---
## Statement

Every [Hausdorff](../properties/t2.md), [path connected](../properties/path-connected.md)
space is [arc connected](../properties/arc-connected.md).

## Proof

Join any two distinct points by a path and
[extract an injective path with the same endpoints](hausdorff-path-contains-arc.md).
$\blacksquare$
