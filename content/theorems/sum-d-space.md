---
name: 'A disjoint sum is $d$-space iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: d-space
status: lean
lean: TopologyByExample.dSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [$d$-space](../properties/d-space.md) if and only if $X$ and $Y$ are both $d$-space.

## Proof

The specialisation order on $X \sqcup Y$ is the disjoint union of the specialisation orders on $X$ and $Y$, so every nonempty directed subset of $X \sqcup Y$ lies entirely in one summand, where closures and least upper bounds agree with those in the summand. $\blacksquare$
