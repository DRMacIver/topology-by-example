---
value: false
status: lean
lean: TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_lindelof
---
For every subset $S \subseteq \omega_1$, the set $\{(\gamma, 0) : \gamma \in S\}$ is Scott-closed because every element $(\gamma, 0)$ is minimal in the partial order. Thus $U_\alpha = X \setminus \{(\gamma, 0) : \gamma \ne \alpha\}$ is open for each $\alpha < \omega_1$, and $\{U_\alpha : \alpha < \omega_1\}$ is an open cover of $X$. Since $(\alpha, 0)$ belongs only to $U_\alpha$, no proper subcollection covers $X$, so there is no countable subcover. Hence the space is not [Lindelöf](../../properties/lindelof.md). $\blacksquare$
