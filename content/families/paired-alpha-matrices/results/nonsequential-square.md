---
name: The paired cells give a sequentially closed set that is not closed
order: 3
status: lean
lean: TopologyByExample.Alpha.Crossed.not_sequential_joined_square
---
## Statement

The square of a [matrix space with incompatible diagonals](../index.md)
is not [sequential](../../../properties/sequential.md).

## Proof

The product of side $0$ with side $1$ is a closed subspace of the
square. In this product consider the set $A$ of pairs of corresponding
cells with index in the row-finite set $E$ from the fourth condition.
The pair $(o,o)$ is outside $A$, but belongs to its closure by that
condition applied to the two factors of any basic neighbourhood.

Suppose a sequence in $A$ converges in this subspace. If either limit
coordinate is isolated, the sequence is eventually constant in that
coordinate and therefore eventually constant as a sequence of pairs.
Its limit belongs to $A$ by $T_1$ separation. If both coordinates
converge to $o$, the set of indices used passes the tests on both
sides. Being row-finite, it is finite by the third condition.
Again the limit must lie in $A$ since finite sets are closed.

Thus $A$ is sequentially closed but not closed. Since
[closed subspaces of sequential spaces are sequential](../../../theorems/closed-subspace-sequential.md),
the square cannot be sequential. $\blacksquare$
