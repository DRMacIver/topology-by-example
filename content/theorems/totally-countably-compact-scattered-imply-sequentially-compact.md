---
name: Totally countably compact scattered spaces are sequentially compact
kind: implication
hypotheses: [totally-countably-compact, scattered]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.seqCompact_of_scattered
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
[scattered](../properties/scattered.md) space $X$ is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $K$ be a compact subspace of $X$. Every nonempty subset of $K$ has
an isolated point since it has the same subspace topology whether taken
in $K$ or in $X$. Thus $K$ is scattered and hence
[sequentially compact](compact-scattered-implies-sequentially-compact.md).
By the [compact subspace criterion](totally-countably-compact-sequentially-compact-subspaces.md),
$X$ is sequentially compact. $\blacksquare$
