---
name: A closed extension is Lindelöf iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.ClosedExtension.lindelofSpace_iff
---
## Statement

$X^+$ is [Lindelöf](../properties/lindelof.md) if and only if $X$ is Lindelöf.

## Proof

*If $X$ is Lindelöf.* Let $\mathcal{W}$ be an open cover of $X^+$. The traces
$W \cap X$, $W \in \mathcal{W}$, are open in $X$ and cover $X$, so countably many
of them cover $X$. These countably many members of $\mathcal{W}$, together with
one member containing $p$, cover $X^+$.

*If $X^+$ is Lindelöf.* Let $\mathcal{U}$ be an open cover of $X$. If $X$ is empty
there is nothing to prove; otherwise $\mathcal{U}$ is nonempty, and the sets
$U \cup \{p\}$, $U \in \mathcal{U}$, form an open cover of $X^+$. Countably many
of them cover $X^+$, and the corresponding members of $\mathcal{U}$ cover $X$.
$\blacksquare$
