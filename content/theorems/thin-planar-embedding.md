---
name: 'Planar dimension bound from the absence of locally connected open sets'
kind: general
concerns: {properties: [compact, locally-connected, dim-at-most-one]}
status: lean
lean: TopologyByExample.dimAtMostOneSpace_of_embedding_of_empty_connected_locus
---
## Statement

Let $X$ be compact and admit a topological embedding into the plane.
If no nonempty open subspace of $X$ is locally connected,
$X$ has covering dimension at most one.

## Proof

An open disc inside the image would pull back to a nonempty locally
connected open subspace. Thus the compact image has empty interior.
The planar dimension theorem gives covering dimension at most one
for such a compact set, and the embedding is a homeomorphism onto it. $\blacksquare$
