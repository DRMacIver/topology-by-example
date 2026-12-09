---
name: A disjoint sum is KC iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: kc-space
status: lean
lean: TopologyByExample.kcSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [KC](../properties/kc-space.md) if and only if $X$ and $Y$ are both KC.

## Proof

A subset $K_X \sqcup K_Y$ of $X \sqcup Y$ is compact (respectively closed) if and only if both $K_X$ and $K_Y$ are compact (respectively closed) in their summands. $\blacksquare$
