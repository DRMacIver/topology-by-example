---
value: false
status: lean
lean: TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
---
Suppose for contradiction that there is a continuous path $\gamma : I \to X$ with $\gamma(0) = 0$ and $\gamma(1) = \omega_1$.

Because $\{\omega_1\}$ is closed in $X$, the preimage $F = \gamma^{-1}(\{\omega_1\})$ is a nonempty closed subset of $I$, so $t_0 = \inf F$ belongs to $F$. Since $\gamma(0) = 0 \ne \omega_1$, we have $0 < t_0 \le 1$, and $\gamma(t) \in \omega_1$ for all $t \in [0, t_0)$.

For each $n \in \mathbb{N}$, set $s_n = t_0 \cdot \frac{n + 1}{n + 2} \in [0, t_0)$. The compact image $\gamma([0, s_n]) \subseteq \omega_1$ is covered by the open sets $S(\alpha^*)$, where $\alpha^*$ denotes the smallest odd ordinal with $\alpha \le \alpha^*$, as $\alpha$ ranges over $\omega_1$. By compactness, finitely many such open sets cover $\gamma([0, s_n])$, so there is $\beta_n \in \omega_1$ with $\gamma(s_n) \in S(\beta_n)$.

Because the countable set $\{\beta_n : n \in \mathbb{N}\} \subseteq \omega_1$ is bounded above in $\omega_1$, pick an even ordinal $M' \in \omega_1$ with $\beta_n \le M'$ for every $n \in \mathbb{N}$. Then $T(M')$ is an open neighbourhood of $\omega_1 = \gamma(t_0)$. Since $s_n \to t_0$ as $n \to \infty$ and $\gamma$ is continuous, there is $n \in \mathbb{N}$ such that $\gamma(s_n) \in T(M')$. This contradicts $\gamma(s_n) \in S(\beta_n) \subseteq S(M')$, which is disjoint from $T(M')$. Hence $X$ is not path connected. $\blacksquare$
