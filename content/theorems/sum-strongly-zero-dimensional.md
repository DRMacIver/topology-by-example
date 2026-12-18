---
name: A disjoint sum is strongly zero-dimensional iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: strongly-zero-dimensional
status: lean
lean: TopologyByExample.SumExtendedTransfers.stronglyZeroDimensionalSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are strongly zero-dimensional.* Let $A, B \subseteq X \sqcup Y$ be disjoint zero sets. Their traces $A \cap X$ and $B \cap X$ are disjoint zero sets in $X$, so there is a clopen set $U \subseteq X$ with $A \cap X \subseteq U$ and $B \cap X \cap U = \emptyset$. Likewise there is a clopen set $V \subseteq Y$ separating $A \cap Y$ from $B \cap Y$. Since $X$ and $Y$ are clopen in $X \sqcup Y$, the union $U \cup V$ is clopen in $X \sqcup Y$, contains $A$, and is disjoint from $B$.

*If $X \sqcup Y$ is strongly zero-dimensional.* Let $A, B \subseteq X$ be disjoint zero sets in $X$, witnessed by continuous functions $f, g : X \to \mathbb{R}$. Extending $f$ and $g$ by $1$ on $Y$ produces continuous functions on $X \sqcup Y$ whose zero sets are $A$ and $B$. A clopen subset $W$ of $X \sqcup Y$ separating $A$ from $B$ restricts to a clopen subset $W \cap X$ of $X$ separating $A$ from $B$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
