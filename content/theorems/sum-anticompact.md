---
name: Anticompactness in disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.anticompactSpace_sum_iff
---
## Statement

[Anticompactness](../properties/anticompact.md) holds for $X \sqcup Y$ if and only if it holds
for both $X$ and $Y$.

## Proof

*If both summands are anticompact.* A compact set meets each clopen summand in a compact set. If both summands are
anticompact, the union of these two intersections is finite.

*From the sum to its summands.* Every compact subset of a summand remains compact in the sum. $\blacksquare$
