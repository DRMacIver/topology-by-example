---
value: true
status: lean
lean: TopologyByExample.KhalimskyHedgehogOmegaOne.instHereditarilyParacompactSpace
---
Let $Y \subseteq H_{\omega_1}$ and let $\mathcal{U}$ be an open cover of $Y$.

*Case $c \notin Y$.* For each $x = (i, n) \in Y$, choose $U_x \in \mathcal{U}$ containing $x$ and write $U_x = V_x \cap Y$ with $V_x$ open in $H_{\omega_1}$. Since $M(i, n)$ is the smallest open neighbourhood of $(i, n)$ in $H_{\omega_1}$, we have $M(i, n) \cap Y \subseteq U_x$. The family $\{M(i, n) \cap Y : (i, n) \in Y\}$ is therefore an open refinement of $\mathcal{U}$ covering $Y$. It is locally finite: for any $y = (j, m) \in Y$, the open neighbourhood $M(j, m) \cap Y$ meets $M(i, n) \cap Y$ only when $i = j$ and $|n - m| \le 2$, which leaves at most finitely many indices.

*Case $c \in Y$.* Choose $U_0 \in \mathcal{U}$ containing $c$ and write $U_0 = V_0 \cap Y$ with $V_0$ open in $H_{\omega_1}$. Pick $g : I \to \mathbb{N}$ such that $N_g \subseteq V_0$. Consider the family consisting of $N_g \cap Y$ together with $M(i, n) \cap Y$ for all $(i, n) \in Y$ with $n < 2 g(i) + 1$. Every member is open in $Y$, the family refines $\mathcal{U}$ (as $N_g \cap Y \subseteq U_0$ and each $M(i, n) \cap Y$ lies in any member of $\mathcal{U}$ containing $(i, n)$), and it covers $Y$ (points $(i, n) \in Y$ with $n \ge 2 g(i) + 1$ lie in $N_g \cap Y$). To check local finiteness: at $c$, the open neighbourhood $N_{g + 1} \cap Y$ (where $(g + 1)(i) = g(i) + 1$) misses every $M(i, n)$ with $n < 2 g(i) + 1$ because every point $(i, m) \in M(i, n)$ satisfies $m \le n + 1 \le 2 g(i) + 1 < 2 g(i) + 3$, so it meets only $N_g \cap Y$; at a point $(j, m) \in Y$, the open neighbourhood $M(j, m) \cap Y$ meets only $N_g \cap Y$ and those $M(i, n) \cap Y$ with $i = j$ and $|n - m| \le 2$. $\blacksquare$
