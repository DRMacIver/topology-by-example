---
name: Intersections of sequentially compact sets under uniqueness of limits
kind: general
concerns:
  properties: [unique-sequential-limits, sequentially-compact]
status: lean
lean: TopologyByExample.CompactSequenceTests.inter
---
## Statement

In a space with [unique sequential limits](../properties/unique-sequential-limits.md),
the intersection of two [sequentially compact](../properties/sequentially-compact.md)
subspaces is sequentially compact.

## Proof

Let $A$ and $B$ be sequentially compact and take a sequence in $A\cap B$.
Pass to a subsequence converging to a point $a\in A$, then to a further
subsequence converging to a point $b\in B$. This last subsequence still
converges to $a$, so $a=b\in A\cap B$. $\blacksquare$
