---
name: A disjoint sum is ultranormal iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: ultranormal
status: lean
lean: TopologyByExample.SumExtendedTransfers.ultranormalSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [ultranormal](../properties/ultranormal.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are ultranormal.* Let $A, B \subseteq X \sqcup Y$ be disjoint closed sets. Separating $A \cap X$ from $B \cap X$ by a clopen set $U \subseteq X$ and $A \cap Y$ from $B \cap Y$ by a clopen set $V \subseteq Y$ gives a clopen set $U \cup V$ in $X \sqcup Y$ containing $A$ and disjoint from $B$.

*If $X \sqcup Y$ is ultranormal.* Any two disjoint closed subsets $A, B$ of $X$ are closed in $X \sqcup Y$ because $X$ is closed in $X \sqcup Y$. A clopen set $W \subseteq X \sqcup Y$ containing $A$ and disjoint from $B$ meets $X$ in a clopen set separating $A$ from $B$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
