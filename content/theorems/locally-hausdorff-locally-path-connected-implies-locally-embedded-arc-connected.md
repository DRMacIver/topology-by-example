---
name: 'Locally Hausdorff, locally path connected spaces are locally connected by embedded arcs'
kind: implication
hypotheses: [locally-hausdorff, locally-path-connected]
conclusion: locally-embedded-arc-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.of_local_hausdorff_path
---
## Statement

Locally Hausdorff, locally path connected spaces are locally connected by embedded arcs.

## Proof

Intersect an open neighbourhood of a point with an open Hausdorff neighbourhood. The
path component of the point in the intersection is open by local path connectedness. It
is Hausdorff, so it is [arc
connected](hausdorff-path-connected-implies-arc-connected.md), and its injective paths
are [embeddings](arc-connected-t2-implies-embedded-arc-connected.md). $\blacksquare$
