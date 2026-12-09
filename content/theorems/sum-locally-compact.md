---
name: A disjoint sum is locally compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.locallyCompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [locally compact](../properties/locally-compact.md) if and only if $X$ and $Y$ are both locally compact.

## Proof

Because $X$ and $Y$ are clopen in $X \sqcup Y$, compact neighbourhood bases at points of $X \sqcup Y$ correspond directly to compact neighbourhood bases in the two summands. $\blacksquare$
