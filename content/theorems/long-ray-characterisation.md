---
name: 'Characterisation of the long ray'
kind: characterisation
hypotheses: [connected, t2, locally-half-line, ~separable, ~locally-one-euclidean]
spaces: [long-ray]
status: lean
lean: TopologyByExample.LongRecognition.longRay
---
## Statement

A nonseparable connected Hausdorff space locally modelled on the Euclidean
half-line that fails to be locally $1$-Euclidean is homeomorphic to the
[long ray](../spaces/long-ray/index.md).

## Proof

The [three possible spaces](nonseparable-connected-half-line-characterisation.md)
are the long ray, the long line and the open long ray. Each point of the
last two lies in the interior of a closed interval order-isomorphic to
$[0,1]$, giving a real chart. This leaves only the long ray. $\blacksquare$
