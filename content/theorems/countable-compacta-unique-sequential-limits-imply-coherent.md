---
name: Unique sequential limits and countable compact subsets imply coherence
kind: implication
hypotheses: [compact-sets-countable, unique-sequential-limits]
conclusion: coherent
status: lean
lean: TopologyByExample.CompactSetsCountable.coherent
---
## Statement

Suppose [every compact subset is countable](../properties/compact-sets-countable.md)
and [sequential limits are unique](../properties/unique-sequential-limits.md).
Then the space is [coherent](../properties/coherent.md).

## Proof

Let $K$ and $L$ be compact subsets. Both are
[sequentially compact](compact-countable-implies-sequentially-compact.md).
By uniqueness of sequential limits
[their intersection is sequentially compact](sequentially-compact-intersection-unique-limits.md)
and hence [countably compact](sequentially-compact-implies-countably-compact.md).
It is also countable and therefore [Lindelöf](countable-implies-lindelof.md).
Together these give [compactness](lindelof-countably-compact-implies-compact.md)
even without assuming saturation. $\blacksquare$
