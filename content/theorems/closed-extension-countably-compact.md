---
name: A closed extension is countably compact iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: countably-compact
status: lean
lean: TopologyByExample.ClosedExtension.countablyCompactSpace_iff
---
## Statement

$X^+$ is [countably compact](../properties/countably-compact.md) if and only if
$X$ is countably compact.

## Proof

*If $X$ is countably compact.* Let $\mathcal{W}$ be a countable open cover of
$X^+$. The traces $W \cap X$, $W \in \mathcal{W}$, form a countable open cover of
$X$, so finitely many of them cover $X$. These finitely many members of
$\mathcal{W}$, together with one member containing $p$, cover $X^+$.

*If $X^+$ is countably compact.* Let $\mathcal{U}$ be a countable open cover of
$X$. If $X$ is empty there is nothing to prove; otherwise $\mathcal{U}$ is
nonempty, and the sets $U \cup \{p\}$, $U \in \mathcal{U}$, form a countable open
cover of $X^+$. Finitely many of them cover $X^+$, and the corresponding members
of $\mathcal{U}$ cover $X$. $\blacksquare$
