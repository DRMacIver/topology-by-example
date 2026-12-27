---
name: Pulling back countability of compact subsets
kind: general
concerns: {properties: [compact-sets-countable]}
status: lean
lean: TopologyByExample.CompactSetsCountable.of_countable_fibres
---
## Statement

Let $f:X\to Y$ be continuous with countable fibres. If $Y$ has
[only countable compact subsets](../properties/compact-sets-countable.md), then so does $X$.

## Proof

For a compact $K\subseteq X$, the image $f[K]$ is compact,
hence countable. Thus $K$ lies in a countable union of countable fibres. $\blacksquare$
