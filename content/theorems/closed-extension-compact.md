---
name: A closed extension is compact iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.ClosedExtension.compactSpace_iff
---
## Statement

$X^+$ is compact if and only if $X$ is compact.

## Proof

*If $X$ is compact.* Let $\mathcal{W}$ be an open cover of $X^+$. The traces
$W \cap X$, $W \in \mathcal{W}$, are open in $X$ and cover $X$, so finitely many
of them cover $X$. These finitely many members of $\mathcal{W}$, together with
one member containing $p$, cover $X^+$.

*If $X^+$ is compact.* Let $\mathcal{U}$ be an open cover of $X$. If $X$ is empty
there is nothing to prove; otherwise $\mathcal{U}$ is nonempty, and the sets
$U \cup \{p\}$, $U \in \mathcal{U}$, form an open cover of $X^+$. Finitely many of
them cover $X^+$, and the corresponding members of $\mathcal{U}$ cover $X$.
$\blacksquare$
