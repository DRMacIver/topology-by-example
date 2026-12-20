---
name: Creating an isolated point in a sum of cofinite spaces
kind: general
concerns:
  properties: [finite, has-cofinite-topology, toronto, has-isolated-point]
status: lean
lean: TopologyByExample.TorontoStudy.not_toronto_cofiniteSum
---
## Statement

Let $X$ be an infinite set partitioned into infinite blocks, each
of cardinality less than $|X|$. Make the blocks open with the
[cofinite topology](../properties/has-cofinite-topology.md).
Then $X$ is [not Toronto](../properties/toronto.md).

## Proof

No point is isolated since every neighbourhood contains all but
finitely many points of its block. Remove all but one point from a
single block. This removes fewer than $|X|$ points and leaves an
[isolated point](../properties/has-isolated-point.md) in the remaining
subspace, since the block was open. Thus this subspace has size
$|X|$ but cannot be homeomorphic to $X$. $\blacksquare$
