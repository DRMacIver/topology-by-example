---
value: false
status: lean
lean: TopologyByExample.CompactParacompactProfiles.scatteredOmegaOneDoubleTop_not_compactSpace
---
## Proof

Set $U_{\mathrm{top}} = \{x \in X : \pi(x) < \tfrac12\}$, which is open in $X$ because $\pi : X \to I$ is continuous. For each $\alpha \in \omega_1$, set $U_\alpha = I \times \{\beta \in \omega_1 : \beta < \alpha\} \subseteq B$. Each $U_\alpha$ is open in $B$ (it is downward closed in the ordinal coordinate, and every $(t, \gamma) \in U_\alpha$ with $0 < \gamma$ satisfies $I \times \{\beta : \beta < \gamma\} \subseteq U_\alpha$) and contains neither $\infty_0$ nor $\infty_1$, so $U_\alpha$ is open in $X$.

The family $\{U_{\mathrm{top}}\} \cup \{U_\alpha : \alpha \in \omega_1\}$ covers $X$: $\pi(\infty_0) = \pi(\infty_1) = 0 < \tfrac12$, so $\infty_0, \infty_1 \in U_{\mathrm{top}}$, and every $(t, \alpha) \in B$ lies in $U_{\alpha + 1}$. Suppose for contradiction that a finite subfamily covers $X$, and let $F \subseteq \omega_1$ be the finite set of ordinals $\alpha$ such that $U_\alpha$ belongs to this subfamily. Choose an upper bound $\alpha_0 \in \omega_1$ of $F$. The point $(1, \alpha_0 + 1) \in B$ satisfies $\pi(1, \alpha_0 + 1) = 1 \ge \tfrac12$, so $(1, \alpha_0 + 1) \notin U_{\mathrm{top}}$, and for every $\alpha \in F$ we have $\alpha \le \alpha_0 < \alpha_0 + 1$, so $(1, \alpha_0 + 1) \notin U_\alpha$. Thus no finite subfamily covers $X$, and $X$ is not compact. $\blacksquare$
