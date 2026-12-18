---
name: 'Characterisation of the open long ray'
kind: characterisation
hypotheses: [connected, t2, locally-one-euclidean, ~separable, ~countably-compact]
spaces: [open-long-ray]
status: lean
lean: TopologyByExample.LongRecognition.openLongRay
---
## Statement

Every nonseparable connected Hausdorff space that is locally
$1$-Euclidean and fails to be countably compact is homeomorphic to the
[open long ray](../spaces/open-long-ray/index.md).

## Proof

A real chart gives a half-line chart by taking values in the positive
part of the half-line. Thus the [classification with boundary](nonseparable-connected-half-line-characterisation.md)
applies. The long ray is excluded because a proper open initial interval
about its least point is homeomorphic to $[0,1)$, whose endpoint has no
real chart.
In the long line, every countable subset is bounded on both sides and
hence lies in a compact interval. The long line is therefore countably
compact, leaving only the open long ray. $\blacksquare$
