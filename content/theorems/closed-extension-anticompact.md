---
name: A closed extension is anticompact iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.ClosedExtension.anticompactSpace_iff
---
## Statement

$X^+$ is [anticompact](../properties/anticompact.md) if and only if $X$ is anticompact.

## Proof

Write $p$ for the added point of $X^+$.

*If $X$ is anticompact.* Let $K \subseteq X^+$ be compact. We show that $K \cap X$ is compact in $X$. Let $\mathcal{U}$ be an open cover of $K \cap X$ in $X$. If $\mathcal{U}$ is empty, then $K \cap X = \emptyset$ and the empty subcover suffices. Otherwise, the sets $U \cup \{p\}$, $U \in \mathcal{U}$, are open in $X^+$ and cover $K$, so finitely many of them cover $K$; the corresponding members of $\mathcal{U}$ cover $K \cap X$. Since $X$ is anticompact, $K \cap X$ is finite, and therefore $K \subseteq (K \cap X) \cup \{p\}$ is finite.

*If $X^+$ is anticompact.* Let $S \subseteq X$ be compact in $X$. Because the inclusion $X \hookrightarrow X^+$ is continuous, $S$ is compact in $X^+$, hence finite. $\blacksquare$
