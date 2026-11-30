---
name: A disjoint sum is perfectly normal iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: perfectly-normal
status: lean
lean: TopologyByExample.perfectlyNormalSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [perfectly normal](../properties/perfectly-normal.md) if and only if $X$ and $Y$ are both perfectly normal.

## Proof

*If $X$ and $Y$ are perfectly normal.* The sum is normal, by the theorem that [a sum is normal iff both summands are](sum-normal.md). Let $F$ be closed in $X \sqcup Y$, and write $F \cap X = \bigcap_n U_n$ and $F \cap Y = \bigcap_n V_n$ with $U_n$ open in $X$ and $V_n$ open in $Y$. Each $U_n \cup V_n$ is open, and $F = \bigcap_n (U_n \cup V_n)$: a point of $X$ lies in every $U_n \cup V_n$ exactly when it lies in every $U_n$, that is, in $F \cap X$, and likewise for $Y$.

*If $X \sqcup Y$ is perfectly normal.* Each of $X$ and $Y$ is a subspace of $X \sqcup Y$, so it is perfectly normal by the theorem that [subspaces of perfectly normal spaces are perfectly normal](subspace-perfectly-normal.md). $\blacksquare$
