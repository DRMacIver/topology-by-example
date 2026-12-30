---
name: 'A space with a countable Fσ partition into pieces with small diagonals has a small diagonal'
kind: general
concerns:
  properties: [small-diagonal]
status: lean
lean: TopologyByExample.HalfLineBridges.Partition.small
---
## Statement

If a space has a countable partition into
[$F_\sigma$](../glossary/g-delta-and-f-sigma-sets.md) subspaces
each with a [small diagonal](../properties/small-diagonal.md),
then the whole space has a small diagonal.

## Proof

Write each part as a countable union of closed sets. Given
uncountably many ordered pairs of distinct points, some two of
these closed sets $F,G$ have uncountably many of the pairs
in $F\times G$.

If $F,G$ come from different parts, the closed rectangle
$F\times G$ misses the diagonal, so these pairs suffice.
Otherwise $F\cup G$ [inherits a small diagonal](small-diagonal-injections.md)
from their common part. Select an uncountable subfamily whose
closure in $(F\cup G)^2$ misses the diagonal. This square is
closed, so the same holds in the ambient space. $\blacksquare$
