---
name: A $G_\delta$-diagonal is small
kind: implication
hypotheses: [gdelta-diagonal]
conclusion: small-diagonal
status: lean
lean: TopologyByExample.SmallDiagonal.of_gdelta
---
## Statement

Every space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md) has a [small diagonal](../properties/small-diagonal.md).

## Proof

The deleted square is a countable union of closed subsets of the
square. Any uncountable set of pairs off the diagonal meets one of those
sets in uncountably many points. The closure of this intersection still
misses the diagonal. $\blacksquare$
