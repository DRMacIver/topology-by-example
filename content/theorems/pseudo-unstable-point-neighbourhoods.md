---
name: Connected complements near a pseudo-unstable point
kind: general
concerns:
  properties: [continuum-space]
status: lean
lean: TopologyByExample.UnstablePoint.PseudoAvoids.connected_compl_basis
---
## Statement

Each [pseudo-unstable point](pseudo-unstable-point-criterion.md)
of a [continuum](../properties/continuum-space.md) has a base of
open neighbourhoods with nonempty connected complement.

## Proof

Let $U$ be an open neighbourhood of the point $p$. The
[compact subset theorem](pseudo-avoidance-compact-subsets.md)
places $X\setminus U$ in a nonempty compact connected subset $L$
of $X\setminus\{p\}$. Since $L$ is closed, $X\setminus L$ is an
open neighbourhood of $p$ contained in $U$. $\blacksquare$
