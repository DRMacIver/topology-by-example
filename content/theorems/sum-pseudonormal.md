---
name: A disjoint sum is pseudonormal iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: pseudonormal
status: lean
lean: TopologyByExample.SumExtendedTransfers.pseudonormalSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [pseudonormal](../properties/pseudonormal.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are pseudonormal.* Let $A, B \subseteq X \sqcup Y$ be disjoint closed sets with $A$ countable. Then $A \cap X$ and $B \cap X$ are disjoint closed sets in $X$ with $A \cap X$ countable, so disjoint open subsets $U_X, V_X \subseteq X$ separate them. Similarly disjoint open subsets $U_Y, V_Y \subseteq Y$ separate $A \cap Y$ from $B \cap Y$. Then $U_X \cup U_Y$ and $V_X \cup V_Y$ are disjoint open subsets of $X \sqcup Y$ separating $A$ and $B$.

*If $X \sqcup Y$ is pseudonormal.* Each summand is a closed subspace of $X \sqcup Y$. Separating a countable closed subset of $X$ from a disjoint closed subset of $X$ in $X \sqcup Y$ and intersecting with $X$ gives the separation in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
