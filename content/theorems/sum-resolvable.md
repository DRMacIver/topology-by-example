---
name: 'A disjoint sum is resolvable iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: resolvable
status: lean
lean: TopologyByExample.ResolvableSpace.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is
[resolvable](../properties/resolvable.md) if and only if both $X$ and $Y$ are.

## Proof

Intersect two disjoint dense subsets of the sum with each open summand
to obtain a pair of disjoint dense sets there. Conversely, given such
pairs $A_X,B_X$ in $X$ and $A_Y,B_Y$ in $Y$, the sets $A_X\sqcup A_Y$
and $B_X\sqcup B_Y$ are disjoint and dense in the sum. $\blacksquare$
