---
name: 'A disjoint sum is $T_D$ iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: t-d
status: lean
lean: TopologyByExample.tdSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [$T_D$](../properties/t-d.md) if and only if $X$ and $Y$ are both $T_D$.

## Proof

Singletons in $X \sqcup Y$ are locally closed if and only if singletons in each clopen summand $X$ and $Y$ are locally closed. $\blacksquare$
