---
value: true
status: lean
lean: TopologyByExample.ThomasCorkscrew.scatteredSpace
---
Each [plank quadrant](results/closed-plank.md) $q_n(P)$ is a closed subspace homeomorphic to the Thomas plank, which is [scattered](../thomas-plank/scattered.md). A finite union of closed scattered subspaces is scattered: by induction on the number of pieces, if a nonempty subset $S$ lies in the first closed piece $F_1$, then $S$ has an isolated point because $F_1$ is scattered; otherwise $S \setminus F_1$ is nonempty, relatively open in $S$, and contained in the union of the remaining pieces, so an isolated point of $S \setminus F_1$ is isolated in $S$.

Let $S \subseteq X$ be nonempty. We show that $S$ has an isolated point.

*Case $S$ meets $q_n(P)$ for some $n \in \mathbb{Z}$.* Choose $x \in S \cap q_n(P)$. Every point in the fibre $q^{-1}(\{x\})$ lies in the open set $O = P_{n-1} \cup P_n \cup P_{n+1} \subseteq Z$. Since the [quotient map $q : Z \to X$ is closed](regular.md), $W = X \setminus q(Z \setminus O)$ is an open neighbourhood of $x$ contained in $q(O) = q_{n-1}(P) \cup q_n(P) \cup q_{n+1}(P)$. Because $q(O)$ is a union of three closed scattered subspaces, it is scattered, so the nonempty relatively open subset $S \cap W$ of $S$ has an isolated point, which is also isolated in $S$.

*Case $S \subseteq \{a^-, a^+\}$.* Each singleton $\{a^-\}$ and $\{a^+\}$ is closed in $X$ because its preimage in $Z$ is a closed singleton (its complement in $Z$ contains every $P_n$ and an open tail around the other end). Thus $\{a^-, a^+\}$ is a finite T₁ — hence discrete — subspace, so every point of $S$ is isolated in $S$.

Therefore $X$ is scattered. $\blacksquare$
