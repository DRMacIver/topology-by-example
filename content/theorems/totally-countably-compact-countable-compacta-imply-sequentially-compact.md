---
name: Sequential compactness from total countable compactness and countable compact subsets
kind: implication
hypotheses: [totally-countably-compact, compact-sets-countable]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.seqCompact_of_countable_compacta
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
space with [only countable compact subsets](../properties/compact-sets-countable.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Each sequence has a subsequence contained in a compact set $K$.
Since $K$ is countable, it [has a countable network](countable-implies-countable-network.md).
Thus $K$ is [sequentially compact](countable-network-countably-compact-imply-sequentially-compact.md)
and a further subsequence converges in $K$. $\blacksquare$
