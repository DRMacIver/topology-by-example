---
name: 'A disjoint sum is $C$-space iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: c-space
status: lean
lean: TopologyByExample.cSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [$C$-space](../properties/c-space.md) if and only if $X$ and $Y$ are both $C$-space.

## Proof

Because $X$ and $Y$ are clopen in $X \sqcup Y$, principal upper sets and their interiors are computed within each summand. $\blacksquare$
