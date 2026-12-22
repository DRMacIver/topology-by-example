---
name: Local arcs in weak Hausdorff spaces
kind: implication
hypotheses: [weak-hausdorff, locally-path-connected]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.WeakHausdorffSpace.locallyArcConnected
---
## Statement

Every [locally path connected](../properties/locally-path-connected.md)
[weak Hausdorff space](../properties/weak-hausdorff.md) is
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

Weak Hausdorffness passes to every subspace. Indeed, a continuous map
from a compact Hausdorff space to the subspace has closed image in the
ambient space by composition with the inclusion, hence closed image
in the subspace.

Given a point in an open set, its path component in that set is open
by local path connectedness. The component is path connected and weak
Hausdorff, so it is [arc connected](path-connected-weak-hausdorff-implies-arc-connected.md).
These components give the required neighbourhood base. $\blacksquare$
