---
name: 'A continuum of distinguishable loops near each point'
status: lean
lean: TopologyByExample.MengerCurve.small_separated_loops
order: 10
---
## Statement

For every $x\in M$ and neighbourhood $U$ of $x$, there are loops at
$x$ in $U$ indexed by the binary sequences. Given two different
sequences, some homomorphism $\pi_1(M,x)^{\mathrm{ab}}\to\mathbb Z$
distinguishes their classes.

## Proof

The Menger curve is a [compact](../compact.md)
[locally connected](../locally-connected.md) metric space and is thus
[locally path connected](../../../theorems/completely-metrizable-locally-connected-implies-locally-path-connected.md).
It has [dimension at most one](../dim-at-most-one.md) and
[circles in every nonempty open set](circles.md).
The [small loops theorem](../../../theorems/small-circles-many-loops.md)
applies at $x$. $\blacksquare$
