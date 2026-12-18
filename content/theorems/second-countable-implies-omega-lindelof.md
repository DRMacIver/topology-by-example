---
name: Second-countable spaces are ω-Lindelöf
kind: implication
hypotheses: [second-countable]
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.TargetSpaceClosures.omegaLindelof_of_secondCountable
---
## Statement

Every [second-countable](../properties/second-countable.md) space is [$\omega$-Lindelöf](../properties/omega-lindelof.md).

## Proof

Let $\mathcal{B}$ be a countable basis for $X$, and let $\mathcal{U}$ be an $\omega$-cover of $X$. The collection $\mathcal{W}$ of all finite unions of sets in $\mathcal{B}$ is countable. For each $W \in \mathcal{W}$ that is contained in some member of $\mathcal{U}$, choose one $U_W \in \mathcal{U}$ with $W \subseteq U_W$. The resulting subfamily $\mathcal{U}_0 \subseteq \mathcal{U}$ is countable. Given any finite subset $F \subseteq X$, pick $U \in \mathcal{U}$ with $F \subseteq U$; for each $x \in F$ choose $B_x \in \mathcal{B}$ with $x \in B_x \subseteq U$. Then $W = \bigcup_{x \in F} B_x \in \mathcal{W}$ satisfies $F \subseteq W \subseteq U$, so $F \subseteq W \subseteq U_W \in \mathcal{U}_0$. Thus $\mathcal{U}_0$ is a countable $\omega$-subcover of $\mathcal{U}$. $\blacksquare$
