---
name: The open half-plane is an open Euclidean subspace
status: lean
lean: TopologyByExample.Niemytzki.isOpenEmbedding_ofUpper
order: 2
---
## Statement

The open upper half-plane $H$ is open in $N$, and the subspace topology it inherits from $N$ is its
Euclidean topology.

## Proof

Every point of $H$ is the centre of a Euclidean open disc contained in $H$, so $H$ is open in $N$.
Since $H$ is open, a set $W \subseteq H$ is open in the subspace $H$ if and only if it is open in
$N$, and since $W$ contains no point of the axis, this holds if and only if every point of $W$ is the
centre of a Euclidean open disc contained in $W$, that is, if and only if $W$ is open in the
Euclidean topology. $\blacksquare$
