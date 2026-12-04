---
value: true
status: lean
lean: TopologyByExample.ScatteredOmegaOneInterval.preconnectedSpace
---
Suppose $U$ and $V$ are open subsets of $X$ covering $X$ with both $U$ and $V$ nonempty; we show that $U \cap V$ is nonempty.

Define $U_0 = \{t \in I : (t, 0) \in U\}$ and $V_0 = \{t \in I : (t, 0) \in V\}$. Pick $(p, \alpha) \in U$. If $\alpha = 0$ then $p \in U_0$, and if $0 < \alpha$ then downward closure of $U$ gives $(p, 0) \in U$, so $p \in U_0$. Thus $U_0$ is nonempty, and similarly $V_0$ is nonempty.

Let $\overline{U_0}$ and $\overline{V_0}$ denote the closures of $U_0$ and $V_0$ in the Euclidean topology on $I$. Since $U \cup V = X$, we have $U_0 \cup V_0 = I$ and therefore $\overline{U_0} \cup \overline{V_0} = I$. Because $I$ is connected and both $\overline{U_0}$ and $\overline{V_0}$ are nonempty closed subsets of $I$, their intersection is nonempty: otherwise $\overline{U_0}$ would be a proper nonempty open and closed subset of $I$. Choose $t \in \overline{U_0} \cap \overline{V_0}$.

Consider the point $(t, 1) \in X$, where $1$ is the successor of $0$ in $\omega_1$. Since $U \cup V = X$, either $(t, 1) \in U$ or $(t, 1) \in V$.
- *Case $(t, 1) \in U$.* Because $0 < 1$, openness of $U$ gives a Euclidean open neighbourhood $W \subseteq I$ of $t$ with $W \times \{0\} \subseteq U$. Since $t \in \overline{V_0}$, there exists $s \in W \cap V_0$. Then $(s, 0) \in U \cap V$.
- *Case $(t, 1) \in V$.* Exchanging the roles of $U$ and $V$ gives a Euclidean open neighbourhood $W \subseteq I$ of $t$ with $W \times \{0\} \subseteq V$ and a point $s \in W \cap U_0$, so $(s, 0) \in U \cap V$.

In either case $U \cap V$ is nonempty, so $X$ is connected. $\blacksquare$
