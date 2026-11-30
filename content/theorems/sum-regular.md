---
name: A disjoint sum is regular iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: regular
status: lean
lean: TopologyByExample.regularSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [regular](../properties/regular.md) if and only if $X$ and $Y$ are both regular.

## Proof

*If $X$ and $Y$ are regular.* Let $F \subseteq X \sqcup Y$ be closed and $p \notin F$. Exchanging the roles of $X$ and $Y$ if necessary, we may assume that $p \in X$. The set $F \cap X$ is closed in $X$ and does not contain $p$, so there are disjoint open sets $U \ni p$ and $V \supseteq F \cap X$ of $X$. Then $U$ and $V \cup Y$ are disjoint open sets of $X \sqcup Y$ containing $p$ and $F$.

*If $X \sqcup Y$ is regular.* Each of $X$ and $Y$ is a subspace of $X \sqcup Y$, so it is regular by the theorem that [subspaces of regular spaces are regular](subspace-regular.md). $\blacksquare$
