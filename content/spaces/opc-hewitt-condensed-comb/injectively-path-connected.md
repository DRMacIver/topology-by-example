---
value: true
status: lean
lean: TopologyByExample.OpcHewittCondensedComb.injectivelyPathConnectedSpace
---
## Proof

Let $a, b \in X$ be distinct. If $a, b \in Y$, then because $Y$ is injectively path connected (being regular, T₁, and [path connected](../hewitt-condensed-comb/path-connected.md)), an injective path in $Y$ from $a$ to $b$ remains an injective path in $X$.

Suppose instead that $a \in Y$ and $b = \infty$ (exchanging the roles of $a$ and $b$ reverses the path). By construction of the Hewitt condensation $Y$, some corkscrew copy $c_i : T \to Y$ has its upper ideal end $a^+$ attached to $a$. Excluding the lower end $a^-$ and at most one ordinary point of $T$ that could map to $a$, the map $c_i$ is injective on an open neighbourhood $O' \subseteq T$ of $a^+$. Because $T$ is locally injectively path connected, there is an open injectively path connected neighbourhood $V \subseteq O'$ of $a^+$, which contains an entire level $\chi_M(N)$ of $T$ and hence the closed embedded horizontal ray $R = \{\chi_M(r, 1) : r \ge 0\} \subseteq V$.

Pick an injective path $\alpha : [0, 1] \to V$ from $a^+$ to $\chi_M(0, 1)$, and let $t_0 = \inf \{t \in [0, 1] : \alpha(t) \in R\}$. Because $R$ is closed in $T$ and $a^+ \notin R$, we have $t_0 > 0$ and $\alpha(t_0) = \chi_M(r_0, 1)$ for some $r_0 \ge 0$, while $\alpha(t) \notin R$ for all $t < t_0$. Following $c_i \circ \alpha$ on $[0, t_0]$ and then following the ray $s \mapsto c_i(\chi_M(r_0 + s / (1 - s), 1))$ for $s \in [0, 1)$ to $\infty$ at $s = 1$ yields an injective map $\gamma : [0, 1] \to X$ from $a$ to $\infty$. Continuity at $s = 1$ holds because $c_i \circ \chi_M \circ (r \mapsto (r, 1))$ is a closed embedding of $[0, \infty)$ into $Y$, so the preimage of any compact closed set $K \subseteq Y$ is compact and hence bounded above in $[0, \infty)$. Therefore $X$ is injectively path connected. $\blacksquare$
