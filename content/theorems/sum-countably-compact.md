---
name: A disjoint sum is countably compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: countably-compact
status: lean
lean: TopologyByExample.countablyCompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [countably compact](../properties/countably-compact.md) if and
only if $X$ and $Y$ are both countably compact.

## Proof

*If $X$ and $Y$ are countably compact.* Let $\mathcal{W}$ be a countable open
cover of $X \sqcup Y$. The sets $W \cap X$, $W \in \mathcal{W}$, form a
countable open cover of $X$, so finitely many members of $\mathcal{W}$ cover
$X$; likewise for $Y$. Together they form a finite subcover.

*If $X \sqcup Y$ is countably compact.* Let $\mathcal{U}$ be a countable open
cover of $X$. Then $\mathcal{U} \cup \{Y\}$ is a countable open cover of
$X \sqcup Y$; a finite subcover, with $Y$ removed, covers $X$. Exchanging the
roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
