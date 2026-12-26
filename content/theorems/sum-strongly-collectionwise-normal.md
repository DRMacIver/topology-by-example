---
name: Strong collectionwise normality of a disjoint sum
kind: transfer
operator: sum
rule: iff-all
property: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.stronglyCollectionwiseNormalSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
if and only if both summands are strongly collectionwise normal.

## Proof

The forward implication follows because the summands are
[closed subspaces](closed-subspace-strongly-collectionwise-normal.md).

Conversely, restrict a diagonal neighbourhood $R$ to each summand.
Choose diagonal neighbourhoods $S_X\subseteq X^2$ and $S_Y\subseteq Y^2$
whose composites with themselves lie in the respective restrictions.
Their union is a diagonal neighbourhood since both summands are open.
In a composable pair of its elements all three points lie in a single
summand, so the composite is contained in $R$. $\blacksquare$
