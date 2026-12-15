---
name: A disjoint sum is hereditarily collectionwise normal iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.SatX2.hereditarilyCollectionwiseNormal_sum_iff
---
## Statement

$X \sqcup Y$ is [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md) if and only if $X$ and $Y$ both are.

## Proof

*If $X$ and $Y$ are hereditarily collectionwise normal.* A subspace $D$ of $X \sqcup Y$ is the disjoint sum of $D \cap X$ and $D \cap Y$, each of which is collectionwise normal as a subspace of a summand. So it is enough to show that a disjoint sum $A \sqcup B$ of collectionwise normal spaces is collectionwise normal. Let $(F_i)$ be a discrete family of closed subsets of $A \sqcup B$. The traces $F_i \cap A$ form a discrete family of closed subsets of $A$, and the traces $F_i \cap B$ one in $B$. Choose pairwise disjoint open sets $U_i \supseteq F_i \cap A$ in $A$ and $V_i \supseteq F_i \cap B$ in $B$. Then the sets $U_i \cup V_i$ are pairwise disjoint open sets of $A \sqcup B$ containing $F_i$.

*If $X \sqcup Y$ is hereditarily collectionwise normal.* Each summand is a subspace of the sum, and the property is inherited by subspaces. $\blacksquare$
