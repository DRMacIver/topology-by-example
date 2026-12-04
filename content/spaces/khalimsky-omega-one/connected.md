---
value: true
status: lean
lean: TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
---
We prove by transfinite induction on $\alpha \in \omega_1$ that each initial segment $S(\alpha)$ is connected, and deduce that $X$ is connected.

*Adjacent pairs.* For every $\alpha \in \omega_1$, the pair $\{\alpha, \alpha + 1\}$ is connected: if $\alpha$ is even, then every open set containing $\alpha$ also contains $\alpha + 1$, so $\{\alpha, \alpha + 1\} \subseteq \overline{\{\alpha + 1\}}$; if $\alpha$ is odd, then $\alpha + 1$ is even and every open set containing $\alpha + 1$ also contains $\alpha$, so $\{\alpha, \alpha + 1\} \subseteq \overline{\{\alpha\}}$. In either case $\{\alpha, \alpha + 1\}$ lies between a singleton and its closure, hence is connected.

*Transfinite induction for $S(\alpha)$.*
- If $\alpha = 0$, then $S(0) = \{0\}$ is a singleton, hence connected.
- If $\alpha = \beta + 1$, then $S(\beta + 1) = S(\beta) \cup \{\beta, \beta + 1\}$ is the union of two connected sets sharing $\beta$, hence connected.
- If $\alpha$ is a nonzero limit ordinal, then $B_\alpha = \bigcup_{\beta < \alpha} S(\beta)$ is a union of connected sets all containing $0$, hence connected. Every open neighbourhood $U$ of $\alpha$ contains $(\beta, \alpha)$ for some $\beta < \alpha$, and in particular $\beta + 1 \in U \cap B_\alpha$, so $\alpha \in \overline{B_\alpha}$. Thus $B_\alpha \subseteq S(\alpha) \subseteq \overline{B_\alpha}$, so $S(\alpha)$ is connected.

*Connectedness of $X$.* The union $B = \bigcup_{\alpha \in \omega_1} S(\alpha) = \omega_1$ of connected sets all containing $0$ is connected. Every open neighbourhood $U$ of $\omega_1$ contains $\{\gamma \in \omega_1 : \beta < \gamma\}$ for some $\beta \in \omega_1$, and in particular $\beta + 1 \in U \cap B$, so $\omega_1 \in \overline{B}$. Thus $B \subseteq X \subseteq \overline{B}$, so $X$ is connected. $\blacksquare$
