---
name: A disjoint sum is compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.compactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is compact if and only if $X$ and $Y$ are both compact.

## Proof

*If $X$ and $Y$ are compact.* Let $\mathcal{W}$ be an open cover of
$X \sqcup Y$. The sets $W \cap X$, $W \in \mathcal{W}$, form an open cover of
$X$, so finitely many members of $\mathcal{W}$ cover $X$. Likewise finitely many
cover $Y$. Together they form a finite subcover of $\mathcal{W}$.

*If $X \sqcup Y$ is compact.* Let $\mathcal{U}$ be an open cover of $X$. Since
$X$ is open in $X \sqcup Y$, each member of $\mathcal{U}$ is open in
$X \sqcup Y$, so $\mathcal{U} \cup \{Y\}$ is an open cover of $X \sqcup Y$. It
has a finite subcover. Removing $Y$ from this subcover leaves a finite subfamily
of $\mathcal{U}$, which still covers $X$ because $Y$ is disjoint from $X$.
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
