---
name: The open half-plane is an open Euclidean subspace
status: lean
lean: TopologyByExample.HalfDisc.isOpenEmbedding_ofUpper
order: 2
---
## Statement

The open upper half-plane $H$ is open, and the subspace topology it inherits is its Euclidean
topology.

## Proof

Every point of $H$ is the centre of a Euclidean disc inside $H$, so $H$ is open. A subset of $H$
contains no point of the axis, so it is open in the half-disc topology exactly when it is Euclidean
open. $\blacksquare$
