---
value: false
status: lean
lean: TopologyByExample.CoreProductTransfers.sequentialFanTimesContinuumFan_not_countablyTightSpace
---
Let $A = \{((m, n), (f, m)) : f \in \mathbb{N}^{\mathbb{N}},\, m, n \in \mathbb{N},\, n \le f(m)\}$.

*The pair of vertices $(\infty, \infty)$ lies in $\overline{A}$.* Given any basic open neighbourhood $U \times V$ of $(\infty, \infty)$, pick $g \in \mathbb{N}^{\mathbb{N}}$ so that $(m, n) \in U$ whenever $n \ge g(m)$, and then choose $m \in \mathbb{N}$ so that $(g, m) \in V$. Then $((m, g(m)), (g, m)) \in A \cap (U \times V)$.

*No countable subset $C \subseteq A$ has $(\infty, \infty) \in \overline{C}$.* The set $F$ of functions $f \in \mathbb{N}^{\mathbb{N}}$ appearing as the spine index of some point of $C$ is countable. If $F$ is empty, then $C = \emptyset$. Otherwise enumerate $F$ as $(e_j)_{j \in \mathbb{N}}$, set $g(m) = \max_{j \le m} e_j(m) + 1$, and for each $f \in F$ choose $H(f)$ with $e_{H(f)} = f$ (setting $H(f) = 0$ for $f \notin F$). Let $U = \{\infty\} \cup \{(m, n) : n \ge g(m)\}$ and $V = \{\infty\} \cup \{(f, k) : k \ge H(f)\}$. Then $U \times V$ is an open neighbourhood of $(\infty, \infty)$, and no point $((m, n), (f, m)) \in C$ lies in $U \times V$: if $m \ge H(f)$ and $n \ge g(m)$, then $n \ge g(m) > e_{H(f)}(m) = f(m) \ge n$, a contradiction.

Hence the product does not have [countable tightness](../../properties/countable-tightness.md). $\blacksquare$
