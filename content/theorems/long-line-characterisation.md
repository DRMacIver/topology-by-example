---
name: 'Characterisation of the long line'
kind: characterisation
hypotheses: [connected, t2, countably-compact, locally-one-euclidean, ~separable]
spaces: [long-line]
status: lean
lean: TopologyByExample.LongRecognition.longLine
---
## Statement

Every nonseparable connected countably compact Hausdorff space that is
locally $1$-Euclidean is homeomorphic to the [long line](../spaces/long-line/index.md).

## Proof

A real chart gives a half-line chart by taking values in the positive
part of the half-line. Thus the [classification with boundary](nonseparable-connected-half-line-characterisation.md)
applies. The long ray is excluded because a proper open initial interval
about its least point is homeomorphic to $[0,1)$, whose endpoint has no
real chart.
The open long ray is also excluded. A sequence decreasing to the omitted
least point has no accumulation point in the open long ray, contrary to
countable compactness. Only the long line remains. $\blacksquare$
