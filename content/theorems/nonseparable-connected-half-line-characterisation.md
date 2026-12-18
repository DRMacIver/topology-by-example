---
name: 'Nonseparable connected one-manifolds with boundary'
kind: characterisation
hypotheses: [connected, t2, locally-half-line, ~separable]
spaces: [long-ray, long-line, open-long-ray]
status: lean
lean: TopologyByExample.LongRecognition.halfLineTrichotomy
---
## Statement

Every nonseparable connected Hausdorff space locally modelled on the
Euclidean half-line is homeomorphic to the [long ray](../spaces/long-ray/index.md), the [long line](../spaces/long-line/index.md)
or the [open long ray](../spaces/open-long-ray/index.md).

## Proof

The charts give local compactness, local orderability and local path
connectedness. Together with Hausdorffness and connectedness these imply
regularity and path connectedness. Compactness would give a finite cover
by second-countable open charts and make the space second countable,
contradicting nonseparability. Thus the space is
[linearly orderable](noncompact-connected-regular-locally-orderable-implies-linearly-orderable.md).
Apply the [classification of nonseparable path-connected ordered spaces](nonseparable-path-connected-lots-characterisation.md). $\blacksquare$
