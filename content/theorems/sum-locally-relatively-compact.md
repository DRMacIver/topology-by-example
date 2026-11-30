---
name: A disjoint sum is locally relatively compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-relatively-compact
status: lean
lean: TopologyByExample.locallyRelativelyCompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [locally relatively compact](../properties/locally-relatively-compact.md) if and only if $X$ and $Y$ are both locally relatively compact.

## Proof

Since $X$ is closed in $X \sqcup Y$, the closure in $X \sqcup Y$ of a set $A \subseteq X$ lies in $X$ and equals its closure in $X$. Since $X$ is open, a subset of $X$ is open in $X$ exactly when it is open in $X \sqcup Y$. A subset of $X$ is compact in $X$ exactly when it is compact in $X \sqcup Y$. The same holds for $Y$.

*If $X$ and $Y$ are locally relatively compact.* Let $z \in X \sqcup Y$; say $z \in X$, and exchange the roles of $X$ and $Y$ otherwise. There is an open set $U$ of $X$ containing $z$ whose closure in $X$ is compact. Then $U$ is open in $X \sqcup Y$, and its closure there is the same compact set.

*If $X \sqcup Y$ is locally relatively compact.* Let $x \in X$, and let $U$ be an open set of $X \sqcup Y$ containing $x$ with $\overline{U}$ compact. Then $U \cap X$ is open in $X$ and contains $x$. Its closure is a closed subset of the compact set $\overline{U}$, so it is compact, and it is also its closure in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
