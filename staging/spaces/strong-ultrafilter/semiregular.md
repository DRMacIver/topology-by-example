---
value: false
status: lean
lean: TopologyByExample.StrongUltrafilter.not_semiregularSpace
---
Fix $F \in M$. The set $U = \mathbb{N} \cup \{F\}$ is an open neighbourhood of $F$. We show that
no regular open set $V$, that is, one with $V = \operatorname{int} \overline{V}$, satisfies
$F \in V \subseteq U$, so the regular open sets do not form a base.

Suppose $V$ is one, and let $B = V \cap \mathbb{N}$. Then $B \in F$, since $V$ is open, and $B$
is infinite, since $F$ is free. Split $B$ into two disjoint infinite sets; one of them, $C$, does
not belong to $F$. By Zorn's lemma, $C$ and the subsets of $\mathbb{N}$ with finite complement
lie in an ultrafilter $G$, which is free, contains $B$, and differs from $F$.

Every $H \in M$ with $B \in H$ lies in $\overline{V}$: a neighbourhood of $H$ contains
$A \cup \{H\}$ with $A \in H$, and $A \cap B \in H$ is nonempty and contained in $V$. Together
with $B \subseteq V$ this gives $\widetilde{B} \subseteq \overline{V}$. The set $\widetilde{B}$
is [open](results/clopen-sets.md), so
$G \in \widetilde{B} \subseteq \operatorname{int} \overline{V} = V \subseteq U$. But $G \ne F$
and $G \notin \mathbb{N}$, a contradiction. $\blacksquare$
