---
name: 'A continuum of loops at each boundary point'
status: lean
lean: TopologyByExample.MandelbrotBoundary.small_separated_loops
order: 27
---
## Statement

Fix $b\in B$ and a neighbourhood $V$ of $b$ in $B$. There are loops in
$V$ at $b$, one for each binary sequence, such that for any two distinct
sequences some homomorphism $\pi_1(B,b)^{\mathrm{ab}}\to\mathbb Z$
distinguishes the corresponding classes.

## Proof

The boundary is a [compact](../compact.md)
[locally connected](../locally-connected.md) metric space. Thus it is
[locally path connected](../../../theorems/completely-metrizable-locally-connected-implies-locally-path-connected.md).
It has [dimension at most one](../dim-at-most-one.md). Since it has
[circles in every neighbourhood](small-circles.md), the
[small loops construction](../../../theorems/small-circles-many-loops.md)
applies inside $V$. Its winding numbers are computed using maps on
all of $B$, so the distinction survives passage from $V$ to $B$. $\blacksquare$
