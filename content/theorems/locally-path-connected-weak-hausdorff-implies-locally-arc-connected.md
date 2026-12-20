---
name: Locally path connected weak Hausdorff spaces are locally arc connected
kind: implication
hypotheses: [locally-path-connected, weak-hausdorff]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.locallyArcConnectedSpace_of_weakHausdorff
---
## Statement

Every [locally path connected](../properties/locally-path-connected.md)
[weak Hausdorff](../properties/weak-hausdorff.md) space is
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

Every subspace $V$ of a weak Hausdorff space $X$ is weak Hausdorff.
Indeed, compose any continuous map from a compact Hausdorff space
into $V$ with the inclusion into $X$. Its image is closed in $X$,
so the original image is closed in $V$.

If $X$ is also locally path connected, it has a basis of open path
connected sets. Each is weak Hausdorff by the preceding argument,
hence [arc connected](path-connected-weak-hausdorff-implies-arc-connected.md).
$\blacksquare$
