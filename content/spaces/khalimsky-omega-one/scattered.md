---
value: true
status: lean
lean: TopologyByExample.KhalimskyOmegaOne.scatteredSpace
---
Let $S \subseteq X$ be nonempty.

- *Case $S \cap \omega_1 = \emptyset$.* Then $S = \{\omega_1\}$, so $X \cap S = \{\omega_1\}$ isolates $\omega_1$ in $S$.
- *Case $S \cap \omega_1 \ne \emptyset$.* Let $\alpha_0$ be the least element of $S \cap \omega_1$.
  - If $\alpha_0$ is odd, then $\{\alpha_0\}$ is open in $X$ and isolates $\alpha_0$ in $S$.
  - If $\alpha_0$ is even and $\alpha_0 + 1 \in S$, then $\alpha_0 + 1$ is odd, so $\{\alpha_0 + 1\}$ is open in $X$ and isolates $\alpha_0 + 1$ in $S$.
  - If $\alpha_0$ is even and $\alpha_0 + 1 \notin S$, then $\alpha_0 + 1$ is odd, so $S(\alpha_0 + 1)$ is an open neighbourhood of $\alpha_0$ in $X$. Every $\gamma \in S(\alpha_0 + 1) \cap S$ satisfies $\alpha_0 \le \gamma \le \alpha_0 + 1$ and $\gamma \ne \alpha_0 + 1$, hence $\gamma = \alpha_0$. Thus $S(\alpha_0 + 1) \cap S = \{\alpha_0\}$ isolates $\alpha_0$ in $S$.

Every nonempty subset of $X$ therefore has an isolated point, so $X$ is scattered. $\blacksquare$
