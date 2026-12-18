---
name: A disjoint sum is a shrinking space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: shrinking
status: lean
lean: TopologyByExample.SumExtendedTransfers.shrinkingSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a [shrinking space](../properties/shrinking.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are shrinking spaces.* Let $\mathcal{U}$ be an open cover of $X \sqcup Y$. Restricting $\mathcal{U}$ to $X$ and shrinking yields an open cover of $X$ whose closures in $X$ refine $\{U \cap X : U \in \mathcal{U}\}$; shrinking the trace on $Y$ yields a corresponding cover of $Y$. For each $U \in \mathcal{U}$, taking the union of the shrinking pieces assigned to $U$ in $X$ and in $Y$ gives an open cover of $X \sqcup Y$ whose closures are contained in the corresponding members of $\mathcal{U}$.

*If $X \sqcup Y$ is a shrinking space.* Given an open cover $\mathcal{U}$ of $X$, adjoin $Y$ to obtain an open cover of $X \sqcup Y$ and shrink it. Intersecting the resulting open sets corresponding to members of $\mathcal{U}$ with $X$ gives an open cover of $X$ whose closures in $X$ lie in the corresponding members of $\mathcal{U}$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
