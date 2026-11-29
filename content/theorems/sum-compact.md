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
$X \sqcup Y$. Finitely many members of $\mathcal{W}$ cover $X$, since the sets
$W \cap X$ form an open cover of $X$, and finitely many cover $Y$. Together
they form a finite subcover.

*If $X \sqcup Y$ is compact.* Let $\mathcal{U}$ be an open cover of $X$. Each
member is open in $X \sqcup Y$, so $\mathcal{U} \cup \{Y\}$ is an open cover of
$X \sqcup Y$. A finite subcover, with $Y$ removed, is a finite subfamily of
$\mathcal{U}$ covering $X$. Exchanging the roles of $X$ and $Y$ gives the same
for $Y$. $\blacksquare$
