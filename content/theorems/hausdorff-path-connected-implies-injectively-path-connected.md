---
name: Hausdorff path connected spaces are injectively path connected
kind: implication
hypotheses: [t2, path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_t2_pathPreconnected
---
## Statement

Every [Hausdorff](../properties/t2.md), [path connected](../properties/path-connected.md)
space is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Join any two distinct points by a path and
[extract an injective path with the same endpoints](hausdorff-path-contains-arc.md).
$\blacksquare$
