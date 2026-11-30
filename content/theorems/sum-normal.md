---
name: A disjoint sum is normal iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: normal
status: lean
lean: TopologyByExample.normalSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [normal](../properties/normal.md) if and only if $X$ and $Y$ are both normal.

## Proof

*If $X$ and $Y$ are normal.* Let $A$ and $B$ be disjoint closed sets of $X \sqcup Y$. Then $A \cap X$ and $B \cap X$ are disjoint closed sets of $X$, so they have disjoint open neighbourhoods $U_X$ and $V_X$ in $X$; likewise $A \cap Y$ and $B \cap Y$ have disjoint open neighbourhoods $U_Y$ and $V_Y$ in $Y$. Then $U_X \cup U_Y$ and $V_X \cup V_Y$ are disjoint open sets containing $A$ and $B$.

*If $X \sqcup Y$ is normal.* Each of $X$ and $Y$ is a closed subspace of $X \sqcup Y$, so it is normal by the theorem that [closed subspaces of normal spaces are normal](closed-subspace-normal.md). $\blacksquare$
