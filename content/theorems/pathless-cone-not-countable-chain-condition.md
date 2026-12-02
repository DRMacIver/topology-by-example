---
name: A lexicographic cone over a nonempty space fails the countable chain condition
kind: transfer
operator: pathless-cone
clauses:
  - [~result.countable-chain-condition]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PathlessCone.not_countableChainCondition
---
## Statement

If $X$ is nonempty, then the uniform cone with lexicographic height over $X$
does not satisfy the countable chain condition.

## Proof

Since $X$ is nonempty, the height map $h$ is a continuous surjection of the
cone onto $K$. The space $K$ has an uncountable family of pairwise disjoint
nonempty open intervals. Their preimages under $h$ are pairwise disjoint,
open and, by surjectivity, nonempty and pairwise distinct. $\blacksquare$
