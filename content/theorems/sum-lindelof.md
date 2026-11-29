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

$X \sqcup Y$ is Lindelöf if and only if $X$ and $Y$ both are.

## Proof

Suppose $X$ and $Y$ are Lindelöf and let $\mathcal{W}$ be an open cover of
$X \sqcup Y$. The sets $W \cap X$, $W \in \mathcal{W}$, form an open cover of
$X$, so countably many $W$ cover $X$; similarly countably many cover $Y$;
together they are a countable subcover. Conversely, suppose $X \sqcup Y$ is
Lindelöf and let $\mathcal{U}$ be an open cover of $X$. Each $U \in \mathcal{U}$
is open in $X \sqcup Y$ (as $X$ is open), so $\mathcal{U} \cup \{Y\}$ is an open
cover of $X \sqcup Y$; a countable subcover, minus $Y$, is a countable
subfamily of $\mathcal{U}$ covering $X$. Likewise for $Y$. $\blacksquare$
