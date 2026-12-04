---
value: true
status: lean
lean: TopologyByExample.ScatteredOmegaOneInterval.scatteredSpace
---
Let $S \subseteq X$ be nonempty. Because $\omega_1$ is well ordered, the set $\{\alpha \in \omega_1 : (t, \alpha) \in S \text{ for some } t \in I\}$ has a least element $\alpha_0$. Choose $t_0 \in I$ such that $(t_0, \alpha_0) \in S$, and put
$$U = \{(t_0, \alpha_0)\} \cup (I \times \{\beta \in \omega_1 : \beta < \alpha_0\}).$$
The set $U$ is open in $X$: every $(t, \alpha) \in U$ has $\alpha \le \alpha_0$, so any $\beta < \alpha$ satisfies $\beta < \alpha_0$ and hence $I \times \{\beta \in \omega_1 : \beta < \alpha\} \subseteq U$, verifying both openness conditions with $V = I$.

By the minimality of $\alpha_0$, no point of $S$ has ordinal coordinate strictly less than $\alpha_0$. Therefore $U \cap S = \{(t_0, \alpha_0)\}$, so $(t_0, \alpha_0)$ is isolated in $S$. Hence $X$ is scattered. $\blacksquare$
