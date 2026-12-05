---
value: false
status: lean
lean: TopologyByExample.CompactParacompactProfiles.scatteredOmegaOneInterval_not_compactSpace
---
## Proof

For each $\alpha \in \omega_1$, the set $U_\alpha = I \times \{\beta \in \omega_1 : \beta < \alpha\}$ is open in $X$: it is downward closed in the ordinal coordinate, and whenever $(t, \gamma) \in U_\alpha$ with $0 < \gamma$, the Euclidean open neighbourhood $V = I$ of $t$ satisfies $I \times \{\beta \in \omega_1 : \beta < \gamma\} \subseteq U_\alpha$.

The family $\{U_\alpha : \alpha \in \omega_1\}$ is an open cover of $X$, since every $(t, \alpha) \in X$ belongs to $U_{\alpha + 1}$. For any finite subset $F \subseteq \omega_1$, let $\alpha_0 \in \omega_1$ be an upper bound of $F$. Then $(0, \alpha_0 + 1) \notin \bigcup_{\alpha \in F} U_\alpha$, because $\alpha \le \alpha_0 < \alpha_0 + 1$ for every $\alpha \in F$. Hence the cover has no finite subcover, and $X$ is not compact. $\blacksquare$
