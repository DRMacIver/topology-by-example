---
name: Hereditary Lindelöfness and uniqueness of sequential limits imply coherence
kind: implication
hypotheses: [hereditarily-lindelof, unique-sequential-limits]
conclusion: coherent
status: lean
lean: TopologyByExample.CompactSequenceTests.coherent_hl
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
space with [unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

Let $A$ and $B$ be compact subsets. Each is hereditarily Lindelöf,
hence [sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).
From a sequence in $A\cap B$ extract a subsequence converging to a point
$a\in A$, then a further subsequence converging to $b\in B$. The latter
still converges to $a$. Uniqueness gives $a=b\in A\cap B$.

Therefore $A\cap B$ is sequentially compact, hence countably compact.
It is Lindelöf by hypothesis and thus
[compact](lindelof-countably-compact-implies-compact.md).
In particular the intersection of two compact saturated subsets is compact. $\blacksquare$
