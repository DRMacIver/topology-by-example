---
name: Euclidean compact sets not containing $0$ are compact
status: lean
lean: TopologyByExample.KTopology.isCompact_image_toReal_symm
order: 3
---
## Statement

Every subset of $\mathbb{R}$ that is compact in the Euclidean topology and does
not contain $0$ is compact in the K-topology.

## Proof

Let $C$ be such a set, and let $\iota$ be the identity map from $\mathbb{R}$ with
the Euclidean topology to $\mathbb{R}$ with the K-topology. Since $0 \notin C$,
the map $\iota$ is
[continuous at every point of $C$](euclidean-away-from-zero.md), so its
restriction to $C$ is a continuous map from $C$ with the Euclidean subspace
topology onto $C$ with the subspace topology of the K-topology. Since
[continuous images of compact spaces are compact](../../../theorems/continuous-image-compact.md),
$C$ is compact in the K-topology. $\blacksquare$

The condition $0 \notin C$ is needed: the Euclidean compact set
$K \cup \{0\}$ is not compact in the K-topology. Indeed, $K$ is closed in the
K-topology, and it is discrete in the subspace topology, since each $1/n$ has a
Euclidean open interval around it that meets $K$ only in $1/n$. Since
[compact discrete spaces are finite](../../../theorems/discrete-compact-implies-finite.md)
and $K$ is infinite, $K$ is a closed subset of $K \cup \{0\}$ that is not
compact, and hence $K \cup \{0\}$ is not compact.
