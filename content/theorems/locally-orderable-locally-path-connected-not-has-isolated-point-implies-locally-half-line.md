---
name: 'Half-line charts in locally path connected locally orderable spaces'
kind: implication
hypotheses: [locally-orderable, locally-path-connected, ~has-isolated-point]
conclusion: locally-half-line
status: lean
lean: TopologyByExample.LocallyOrderableSpace.pathHalfLine
cross_ids:
  pi-base: [T000846]
---
## Statement

Every locally path connected locally orderable space without isolated points is locally modelled on the Euclidean half-line.

## Proof

Fix an orderable neighbourhood of $x$ and a path connected
neighbourhood inside it. Choose an interval $[a,b]$ around $x$ in
the orderable neighbourhood so that it lies in the path connected
neighbourhood. Join $a$ to $b$ by a path there. Its image contains
$[a,b]$ by connectedness and is therefore a neighbourhood of $x$.
It is nontrivial since $x$ is not isolated.

The path image is connected, compact and separable. Being a connected
subspace of an ordered space, it is linearly orderable and hence
[embeds in the real line](connected-linearly-orderable-separable-implies-embeddable-in-real-line.md).
Its image there is a nondegenerate compact interval. Restricting to the
interior of the path image in the original space now gives a chart
around $x$, using a half-open interval at an endpoint and an open
interval elsewhere.
$\blacksquare$
