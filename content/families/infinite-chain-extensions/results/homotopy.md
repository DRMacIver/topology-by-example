---
name: The homotopy type
order: 4
status: lean
lean: TopologyByExample.InfiniteChain.contractible_iff
---
## Statement

The extension $E$ is contractible if and only if $Z$ is contractible.

## Proof

The inclusion and the [projection](kernel.md) are homotopy inverses.
Their composite on $Z$ is the identity. On $E$ the composite $k$
satisfies $k(y)\leq y$, so it is
[homotopic to the identity](../../../theorems/pointwise-specialisation-homotopy.md).

*From $Z$ to $E$.* A contraction of $Z$, composed with the projection
and inclusion, contracts $k$ to a constant map. Precede it with the
homotopy from the identity to $k$.

*From $E$ to $Z$.* Restrict a contraction of $E$ to $Z$ and compose
with the projection. $\blacksquare$
