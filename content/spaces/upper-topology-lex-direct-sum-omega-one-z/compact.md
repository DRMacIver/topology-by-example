---
value: false
status: lean
lean: TopologyByExample.SatW2UpperLexSum.not_compactSpace
---
## Proof

For each countable ordinal $\alpha < \omega_1$, put
$$
V_\alpha = \{g \in G : \exists n \in \mathbb{N},\ -n e_\alpha \le g\}.
$$
Each $V_\alpha$ is an up-set, and if $-n e_\alpha \le g$ then $-(n + 1) e_\alpha \in V_\alpha$ satisfies $-(n + 1) e_\alpha < -n e_\alpha \le g$, so $V_\alpha$ is open. Given any $g \in G$, pick $\beta < \omega_1$ strictly above the finite support of $g$; then $-e_\beta < g$, so $g \in V_\beta$. Thus $\{V_\alpha : \alpha < \omega_1\}$ is an open cover of $G$.

For any finite set $F \subseteq \omega_1$, choose $\beta < \omega_1$ strictly greater than every $\alpha \in F$. For each $\alpha \in F$ and $n \in \mathbb{N}$, the largest coordinate where $-e_\beta$ and $-n e_\alpha$ differ is $\beta$, where $(-e_\beta)(\beta) = -1 < 0 = (-n e_\alpha)(\beta)$, so $-e_\beta < -n e_\alpha$. Hence $-e_\beta \notin \bigcup_{\alpha \in F} V_\alpha$, and the cover has no finite subcover. $\blacksquare$
