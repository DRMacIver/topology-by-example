---
name: The central pseudocircle induces homology isomorphisms
order: 1
status: lean
lean: TopologyByExample.FixedPointPseudocircle.homology
---
## Statement

The inclusion of the central [pseudocircle](../../pseudocircle/index.md)
$C$ into the [enlarged space](../index.md) $X$ induces an isomorphism
on singular homology in every degree with coefficients in any
commutative ring.

## Proof

The further inclusion into the full space of cocountable copies gives
a composite that [induces homology isomorphisms](../../../theorems/cocountable-copies-homology.md).
Hence the map from $C$ to $X$ is injective on homology.

Every homology class of $X$ comes from a
[separable subspace](../../../theorems/separable-support-singular-homology.md)
$S$. On $S$ the map $r$ fixing the central points and sending all
isolated $t_i$ to $a_0$ is
[continuous](../../../theorems/cocountable-copies-projection.md).
Viewed as a map into $X$, it is homotopic to the inclusion of $S$.
Indeed, take $r$ at time zero and the inclusion at all positive
times. Continuity at zero follows because every neighbourhood of
$r(s)$ contains $s$. Hence the class comes from $C$, proving
surjectivity. $\blacksquare$
