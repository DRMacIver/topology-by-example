---
value: false
status: lean
lean: TopologyByExample.ScatteredOmegaOneDoubleTop.not_normalSpace
---
For each $i \in \{0, 1\}$, the complement $X \setminus \{\infty_i\} = \{\infty_{1-i}\} \cup B$ is open in $X$, because its intersection with $B$ is $B$ and $V = I$ witnesses openness at $\infty_{1-i}$. Hence $\{\infty_0\}$ and $\{\infty_1\}$ are disjoint closed subsets of $X$.

Let $U$ and $W$ be open subsets of $X$ with $\infty_0 \in U$ and $\infty_1 \in W$. Openness at $\infty_0$ gives a Euclidean open neighbourhood $V_0 \subseteq I$ of $0$ with $V_0 \times \omega_1 \subseteq U$, and openness at $\infty_1$ gives a Euclidean open neighbourhood $V_1 \subseteq I$ of $0$ with $V_1 \times \omega_1 \subseteq W$. In particular $(0, 0) \in U \cap W$, so $U$ and $W$ are not disjoint. Therefore $X$ is not normal. $\blacksquare$
