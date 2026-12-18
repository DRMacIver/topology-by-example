---
name: A disjoint sum is a k₁-space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: k1-space
status: lean
lean: TopologyByExample.SumExtendedTransfers.compactlyCoherentSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a [$k_1$-space](../properties/k1-space.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are $k_1$-spaces.* Let $A \subseteq X \sqcup Y$ meet every compact subset of $X \sqcup Y$ in a closed subset of that compact set. In particular, $A \cap X$ meets every compact subset of $X$ in a closed subset, so $A \cap X$ is closed in $X$; likewise $A \cap Y$ is closed in $Y$, hence $A$ is closed in $X \sqcup Y$.

*If $X \sqcup Y$ is a $k_1$-space.* Let $A \subseteq X$ meet every compact subset of $X$ in a closed subset. For any compact $K \subseteq X \sqcup Y$, the trace $K \cap X$ is compact in $X$ and closed in $K$, so $A \cap K = A \cap (K \cap X)$ is closed in $K \cap X$ and hence in $K$. Thus $A$ is closed in $X \sqcup Y$, hence in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
