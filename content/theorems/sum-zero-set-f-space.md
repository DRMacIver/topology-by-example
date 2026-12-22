---
name: A disjoint sum is an F-space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: zero-set-f-space
status: lean
lean: TopologyByExample.SumExtendedTransfers.zeroSetFSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is an [F-space](../properties/zero-set-f-space.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are F-spaces.* Let $U, V \subseteq X \sqcup Y$ be disjoint cozero sets. Their traces on $X$ are disjoint cozero sets in $X$, hence contained in disjoint zero sets $A_X, B_X \subseteq X$; similarly $U \cap Y$ and $V \cap Y$ lie in disjoint zero sets $A_Y, B_Y \subseteq Y$. Combining the witnessing continuous functions on each clopen summand shows that $A_X \cup A_Y$ and $B_X \cup B_Y$ are disjoint zero sets in $X \sqcup Y$ containing $U$ and $V$ respectively.

*If $X \sqcup Y$ is an F-space.* Given disjoint cozero sets $U, V \subseteq X$, their complements in $X \sqcup Y$ are $U^c \cup Y$ and $V^c \cup Y$, which are zero sets in $X \sqcup Y$. Thus $U$ and $V$ are disjoint cozero sets in $X \sqcup Y$, hence separated by disjoint zero sets $A, B \subseteq X \sqcup Y$. Restricting to $X$ yields disjoint zero sets $A \cap X$ and $B \cap X$ in $X$ containing $U$ and $V$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
