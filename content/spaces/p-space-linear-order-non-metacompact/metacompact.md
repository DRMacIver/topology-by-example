---
value: false
status: lean
lean: TopologyByExample.PLotsSpace.PLots.not_metacompactSpace
---
## Proof

Write $0$ for the zero element of $\mathrm{AntiLex}$, and for $\alpha < \omega_2$ let $O_\alpha = \{x \in X : x < (\alpha, 0)\}$. These sets are open, and they cover $X$, since every point with first coordinate $\beta$ lies in $O_{\beta + 1}$. Suppose that $\mathcal{V}$ is a point-finite open refinement covering $X$.

Let $E$ be the set of limit ordinals $\alpha < \omega_2$ of cofinality $\omega_1$. For $\alpha \in E$ choose $V_\alpha \in \mathcal{V}$ containing $(\alpha, \bot)$. Since $\alpha$ is a limit ordinal, there is $g(\alpha) < \alpha$ such that $V_\alpha$ contains every $x \in X$ with $(g(\alpha), 0) < x < (\alpha, \bot)$. The set $E$ is stationary in $\omega_2$, so by the pressing-down lemma there are $\gamma < \omega_2$ and an unbounded set $T \subseteq E$ with $g(\alpha) = \gamma$ for all $\alpha \in T$.

Let $p = (\gamma + 1, 0)$. Only finitely many members of $\mathcal{V}$ contain $p$, and each lies in some $O_\beta$, so there is $\beta < \omega_2$ with $V \subseteq O_\beta$ for all $V \in \mathcal{V}$ containing $p$. Let $\mu = \max(\beta, \gamma + 1)$ and choose $\alpha \in T$ with $\alpha > \mu$. Both $p$ and $(\mu, 0)$ lie strictly between $(\gamma, 0)$ and $(\alpha, \bot)$, so both belong to $V_\alpha$. Hence $(\mu, 0) \in V_\alpha \subseteq O_\beta$, which gives $\mu < \beta$, a contradiction. $\blacksquare$
