---
name: A disjoint sum is fully $T_4$ iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: fully-t4
status: lean
lean: TopologyByExample.CoreSumTransfers.fullyT4Space_sum_iff
---
## Statement

The disjoint sum $X \sqcup Y$ is [fully $T_4$](../properties/fully-t4.md) if and only if both $X$ and $Y$ are fully $T_4$.

## Proof

*If $X$ and $Y$ are fully $T_4$.* Given an open cover $\mathcal{U}$ of $X \sqcup Y$, restrict it to open covers of $X$ and $Y$, take open point-star refinements $\mathcal{V}_X$ on $X$ and $\mathcal{V}_Y$ on $Y$, and take the union of their images in $X \sqcup Y$. Because the two summands are disjoint and open, the star of a point in $X$ meets only sets from $\mathcal{V}_X$ and therefore lies inside a member of $\mathcal{U}$, and likewise for points in $Y$.

*If $X \sqcup Y$ is fully $T_4$.* Each summand is a closed subspace, so the property passes to both $X$ and $Y$ by [inheritance by closed subspaces](closed-subspace-fully-t4.md). $\blacksquare$
