---
name: Hausdorff locally path connected spaces are locally arc connected
kind: implication
hypotheses: [t2, locally-path-connected]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.locallyArcConnectedSpace_of_t2_locallyPathConnected
---
## Statement

Every [Hausdorff](../properties/t2.md),
[locally path connected](../properties/locally-path-connected.md) space is
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

For a point $x$ and an open neighbourhood $U$, the path component of $x$ in
$U$ is open and path connected. It is Hausdorff as a subspace, hence
[arc connected](hausdorff-path-connected-implies-arc-connected.md).
These components form the required neighbourhood basis. $\blacksquare$
