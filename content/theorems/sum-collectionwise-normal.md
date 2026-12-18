---
name: A disjoint sum is collectionwise normal iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: collectionwise-normal
status: lean
lean: TopologyByExample.SumExtendedTransfers.collectionwiseNormalSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [collectionwise normal](../properties/collectionwise-normal.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are collectionwise normal.* Let $\mathcal{F}$ be a discrete family of closed subsets of $X \sqcup Y$. The nonempty traces $F \cap X$ ($F \in \mathcal{F}$) form a discrete family of closed sets in $X$, hence admit pairwise disjoint open expansions in $X$; since members of $\mathcal{F}$ are pairwise disjoint, distinct sets in $\mathcal{F}$ have distinct nonempty traces on $X$. Expanding the nonempty traces on $Y$ similarly and taking the union of the two open expansions for each $F \in \mathcal{F}$ gives pairwise disjoint open expansions in $X \sqcup Y$.

*If $X \sqcup Y$ is collectionwise normal.* A discrete family of closed subsets of $X$ remains a discrete family of closed subsets of $X \sqcup Y$, since $X$ is clopen. Intersecting its pairwise disjoint open expansions in $X \sqcup Y$ with $X$ gives pairwise disjoint open expansions in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
