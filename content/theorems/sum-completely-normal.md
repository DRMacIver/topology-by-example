---
name: A disjoint sum is completely normal iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: completely-normal
status: lean
lean: TopologyByExample.completelyNormalSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [completely normal](../properties/completely-normal.md) if and only if $X$ and $Y$ are both completely normal.

## Proof

*If $X$ and $Y$ are completely normal.* Let $A$ and $B$ be separated in $X \sqcup Y$. The closure of $A \cap X$ in $X$ lies in $\overline{A}$, so it does not meet $B \cap X$; with the same argument for $B$, the sets $A \cap X$ and $B \cap X$ are separated in $X$, and they have disjoint open neighbourhoods $U_X$ and $V_X$ in $X$. Likewise $A \cap Y$ and $B \cap Y$ have disjoint open neighbourhoods $U_Y$ and $V_Y$ in $Y$. Then $U_X \cup U_Y$ and $V_X \cup V_Y$ are disjoint open sets containing $A$ and $B$.

*If $X \sqcup Y$ is completely normal.* Each of $X$ and $Y$ is a subspace of $X \sqcup Y$, so it is completely normal by the theorem that [subspaces of completely normal spaces are completely normal](subspace-completely-normal.md). $\blacksquare$
