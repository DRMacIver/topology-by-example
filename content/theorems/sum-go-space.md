---
name: A disjoint sum is a GO-space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: go-space
status: lean
lean: TopologyByExample.SumExtendedTransfers.generalizedOrderedSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a [generalized ordered space](../properties/go-space.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are generalized ordered spaces.* Both summands are $T_1$, so $X \sqcup Y$ is $T_1$. Choose linear orders on $X$ and $Y$ whose order-convex neighbourhoods form local bases, and equip $X \sqcup Y$ with the concatenated linear order placing every element of $X$ below every element of $Y$. Any order-convex neighbourhood of $x$ in $X$ remains an order-convex neighbourhood of $x$ in $X \sqcup Y$, and likewise for $Y$.

*If $X \sqcup Y$ is a generalized ordered space.* Every subspace of a generalized ordered space is a generalized ordered space, so both $X$ and $Y$ are generalized ordered spaces. $\blacksquare$
