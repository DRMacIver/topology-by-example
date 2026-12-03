---
value: true
status: lean
lean: TopologyByExample.TychonoffCorkscrew.scatteredSpace
references:
  - {source: steen-seebach-2e, locator: 'Examples 90–91, item 7'}
---
We show that every nonempty subset $S \subseteq X$ has an isolated point in its subspace topology.

*Finite unions of plank quadrants are scattered.* Each [plank quadrant $q_n(P)$ is a closed subspace](results/closed-plank.md) homeomorphic to the deleted Tychonoff plank, which is [scattered](../deleted-tychonoff-plank/scattered.md). We check by induction on $m \ge 1$ that every nonempty subset $A$ of a union $Q_1 \cup \dots \cup Q_m$ of $m$ closed scattered subspaces has an isolated point. For $m = 1$ this holds since $Q_1$ is scattered. For $m > 1$, if $A \subseteq Q_1$, then $A$ has an isolated point in $Q_1$; otherwise $A \setminus Q_1$ is a nonempty open subset of $A$ contained in $Q_2 \cup \dots \cup Q_m$, so by induction $A \setminus Q_1$ has an isolated point, which is also isolated in $A$.

*Case 1: $S$ meets some plank quadrant $q_n(P)$.* Since the gluing identifications only link adjacent indices, every point of $q_n(P)$ has its full fibre under $q : Z \to X$ inside the open set $U_n = P_{n-1} \cup P_n \cup P_{n+1} \subseteq Z$. Because the [quotient map $q$ is closed](regular.md), the set $W_n = X \setminus q(Z \setminus U_n)$ is open in $X$, contains $q_n(P)$, and satisfies $W_n \subseteq q(U_n) = q_{n-1}(P) \cup q_n(P) \cup q_{n+1}(P)$. Thus $S \cap W_n$ is a nonempty relatively open subset of $S$ lying in a union of three closed scattered quadrants. By the finite-union claim, $S \cap W_n$ has an isolated point, which is isolated in $S$.

*Case 2: $S \subseteq \{a^-, a^+\}$.* Because $q$ is closed, the sets $X \setminus q\bigl(\{a^-\} \cup \bigcup_{n \le 0} P_n\bigr)$ and $X \setminus q\bigl(\{a^+\} \cup \bigcup_{n \ge 0} P_n\bigr)$ are open neighbourhoods of $a^+$ and $a^-$ in $X$ separating the two ends. Hence every point of $S$ is isolated in $S$.

In both cases $S$ has an isolated point, so $X$ is scattered. $\blacksquare$
