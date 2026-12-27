---
name: 'The unique wild point'
status: lean
lean: TopologyByExample.HawaiianEarring.circleAccumulation_eq
order: 33
---
## Statement

The origin $o$ is the only point of $E$ with an embedded circle in
every neighbourhood.

## Proof

At $o$ the [shrinking circles](circles-converge.md) give the assertion.
Delete $o$ and apply [inversion](inversion.md). The first coordinate
of the image belongs to the discrete set
$\{(n+1)/2:n\in\mathbb N\}$. Thus any embedded circle in the punctured
earring would map into a single line. This is impossible since a
nondegenerate compact connected subset of a line is a closed interval,
which has a cut point, while a circle does not.

The earring is locally path connected and of
[dimension at most one](../dim-at-most-one.md), so the
[wild point criterion](../../../theorems/small-circles-wild-points.md)
identifies $o$ as the unique point where semilocal simple connectivity fails. $\blacksquare$
