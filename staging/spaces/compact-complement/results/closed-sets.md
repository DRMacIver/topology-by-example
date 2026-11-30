---
name: The closed sets
status: lean
lean: TopologyByExample.CompactComplement.isClosed_iff
order: 1
---
## Statement

A set $F \subseteq \mathbb{R}$ is closed in the compact complement topology if and
only if $F = \mathbb{R}$ or $F$ is compact in the Euclidean topology.

## Proof

$F$ is closed exactly when $\mathbb{R} \setminus F$ is open, that is, when
$\mathbb{R} \setminus F$ is empty or its complement $F$ is compact in the Euclidean
topology. $\blacksquare$
