---
name: Exact cardinality of the space of tracks
order: 2
status: lean
lean: TopologyByExample.SignLimitTracks.cardinality
---
## Statement

The space has cardinality $2^{\aleph_1}$.

## Proof

Put $\lambda=2^{\aleph_1}$. There are at most $\lambda$ roots
and at most $\lambda^{\aleph_1}=\lambda$ tracks by the
[bounds on $X$ and $J$](../../../theorems/sign-limits.md).
Each track has at most $\aleph_1$ vertices and as many links.

Conversely, the space is an
[F-space in the zero-set sense](../zero-set-f-space.md). With fewer
than $2^{\aleph_1}$ points it would therefore be
[strongly zero-dimensional](../../../theorems/zero-set-f-space-below-power-aleph-one-strongly-zero-dimensional.md).
But the space is [connected](../connected.md), so this would imply
[strong connectedness](../../../theorems/connected-strongly-zero-dimensional-implies-strongly-connected.md),
contrary to the [nonconstant real function](../strongly-connected.md).
$\blacksquare$
