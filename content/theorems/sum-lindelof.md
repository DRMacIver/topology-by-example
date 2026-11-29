---
name: A disjoint sum is Lindelöf iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: lindelof
axioms: []
status: lean
lean: TopologyByExample.lindelofSpace_sum_iff
---
## Statement

$X \sqcup Y$ is Lindelöf if and only if $X$ and $Y$ are both Lindelöf.

## Proof

*If $X$ and $Y$ are Lindelöf.* Let $\mathcal{W}$ be an open cover of
$X \sqcup Y$. The sets $W \cap X$, $W \in \mathcal{W}$, form an open cover of
$X$, so countably many members of $\mathcal{W}$ cover $X$. Likewise countably
many members cover $Y$. Together they form a countable subcover of
$\mathcal{W}$.

*If $X \sqcup Y$ is Lindelöf.* Let $\mathcal{U}$ be an open cover of $X$. Since
$X$ is open in $X \sqcup Y$, each member of $\mathcal{U}$ is open in
$X \sqcup Y$, so $\mathcal{U} \cup \{Y\}$ is an open cover of $X \sqcup Y$. It
has a countable subcover. Removing $Y$ from this subcover leaves a countable
subfamily of $\mathcal{U}$, which still covers $X$ because $Y$ is disjoint from
$X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$.
$\blacksquare$
