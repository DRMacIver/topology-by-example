---
name: The open half-plane is an open Euclidean subspace
status: lean
lean: TopologyByExample.Butterfly.isOpenEmbedding_ofUpper
order: 2
---
## Statement

The open upper half-plane $H$ is open in $X$, and the subspace topology it inherits from $X$ is its
Euclidean topology.

## Proof

Every point of $H$ is the centre of a Euclidean open disc contained in $H$, so $H$ is open in $X$.
Since $H$ is open, a set $W \subseteq H$ is open in the subspace $H$ if and only if it is open in
$X$, and since $W$ contains no point of the axis, this holds if and only if every point of $W$ is the
centre of a Euclidean open disc contained in $W$, that is, if and only if $W$ is open in the
Euclidean topology. $\blacksquare$
