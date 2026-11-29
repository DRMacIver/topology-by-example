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
cover of $X \sqcup Y$. The sets $W \cap X$, $W \in \mathcal{W}$, form a countable
open cover of $X$, so finitely many members of $\mathcal{W}$ cover $X$. Likewise
finitely many cover $Y$. Together they form a finite subcover of $\mathcal{W}$.

*If $X \sqcup Y$ is countably compact.* Let $\mathcal{U}$ be a countable open
cover of $X$. Since $X$ is open in $X \sqcup Y$, each member of $\mathcal{U}$ is
open in $X \sqcup Y$, so $\mathcal{U} \cup \{Y\}$ is a countable open cover of
$X \sqcup Y$. It has a finite subcover. Removing $Y$ from this subcover leaves a
finite subfamily of $\mathcal{U}$, which still covers $X$ because $Y$ is disjoint
from $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$.
$\blacksquare$
