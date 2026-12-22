---
value: true
status: lean
lean: TopologyByExample.DiscreteSupportExamples.semiregular_large
---
## Proof

The sets $\{y\}$ for $y \in Y$ and $N_A$ for finite $A \subseteq Y$ form a base. We show that each of them is regular open. The point $v_\emptyset$ is isolated, since $N_\emptyset = \{v_\emptyset\}$, and so is each point of $Y$. An isolated point lies in the closure of a set only if it lies in the set.

*The sets $N_A$.* Let $z$ be an interior point of $\overline{N_A}$. If $z \in Y$, then $z$ is isolated, so $z \in N_A$. If $z = v_B$, then $B \subseteq N_B \subseteq \overline{N_A}$. The points of $B$ are isolated, so $B \subseteq N_A \cap Y = A$, and $v_B \in N_A$.

*The sets $\{y\}$.* Let $z$ be an interior point of $\overline{\{y\}}$. If $z = v_B$, then $v_\emptyset \in N_B \subseteq \overline{\{y\}}$, which is impossible since $v_\emptyset$ is isolated and differs from $y$. So $z \in Y$, and $z = y$ since $z$ is isolated. $\blacksquare$
