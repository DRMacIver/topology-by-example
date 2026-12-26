---
name: 'A disjoint sum is $T_{1/2}$ iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: t-half
status: lean
lean: TopologyByExample.THalfSpace.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is
[$T_{1/2}$](../properties/t-half.md) if and only if both $X$ and $Y$ are.

## Proof

Each summand is open and closed in the sum. A singleton in a summand is
therefore open in that summand exactly when it is open in the sum, and
likewise for closedness. $\blacksquare$
