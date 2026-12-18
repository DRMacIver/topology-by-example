---
name: Hereditary paracompactness and uniqueness of sequential limits imply coherence
kind: implication
hypotheses: [hereditarily-paracompact, unique-sequential-limits]
conclusion: coherent
status: lean
lean: TopologyByExample.CompactSequenceTests.coherent_hp
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
space with [unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

Let $A$ and $B$ be compact subsets. Both inherit hereditary paracompactness,
so both are [sequentially compact](countably-compact-hereditarily-paracompact-implies-sequentially-compact.md).
From a sequence in $A\cap B$ extract a subsequence converging to a point
$a\in A$, then a further subsequence converging to $b\in B$. The latter
still converges to $a$. Uniqueness gives $a=b\in A\cap B$.

Thus $A\cap B$ is sequentially compact, hence countably compact. It is
also paracompact, so it is [compact](paracompact-countably-compact-implies-compact.md).
This holds in particular for saturated $A$ and $B$. $\blacksquare$
