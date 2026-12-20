---
name: Coherence from a $G_\delta$ diagonal and unique sequential limits
kind: implication
hypotheses: [gdelta-diagonal, unique-sequential-limits]
conclusion: coherent
status: lean
lean: TopologyByExample.CompactSequenceTests.coherent_diagonal
---
## Statement

Every space with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
and [unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

Take compact subsets $A$ and $B$. Both are
[sequentially compact](compact-subspace-diagonal-sequences.md),
and uniqueness of limits makes
[their intersection sequentially compact](sequentially-compact-intersection-unique-limits.md).
Hence $A\cap B$ is
[countably compact](sequentially-compact-implies-countably-compact.md).

Also $A$ has a [countable network](compact-subspace-diagonal-network.md)
and is therefore
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
Thus $A\cap B$ is Lindelöf and hence
[compact](lindelof-countably-compact-implies-compact.md). $\blacksquare$
