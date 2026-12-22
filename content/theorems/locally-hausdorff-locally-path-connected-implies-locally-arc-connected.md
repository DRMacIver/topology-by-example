---
name: 'Locally Hausdorff, locally path connected spaces are locally arc connected'
kind: implication
hypotheses: [locally-hausdorff, locally-path-connected]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.of_local_hausdorff_path
---
## Statement

Locally Hausdorff, locally path connected spaces are locally arc connected.

## Proof

Intersect an open neighbourhood of a point with an open Hausdorff neighbourhood. The
path component of the point in the intersection is open by local path connectedness. It
is Hausdorff, so it is [injectively path
connected](hausdorff-path-connected-implies-injectively-path-connected.md), and its injective paths
are [embeddings](injectively-path-connected-t2-implies-arc-connected.md). $\blacksquare$
