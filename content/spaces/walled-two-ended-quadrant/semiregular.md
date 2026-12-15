---
value: true
status: lean
lean: TopologyByExample.WalledQuadrant.semiregularSpace
---
We show that every open set $U \subseteq W$ contains, around each point $x \in U$, a regular open
set.

*Quadrant points.* Let $p \in U \cap A$. Choose $r > 0$ such that the closed Euclidean ball
$\overline{B}(p, r)$ lies in $U \cap A$, and let $G = \operatorname{int}_A \overline{B(p, r)}^A$.
Because $\overline{B}(p, r)$ is bounded in both coordinates, its complement contains $U_N$ and
$V_N$ for sufficiently large $N$, so $\overline{B}(p, r)$ is closed in $W$. Hence
$\overline{G}^W = \overline{G}^A \subseteq A$, and since $A$ is open in $W$,
$\operatorname{int}_W \overline{G}^W = \operatorname{int}_A \overline{G}^A = G$.

*The end $c$.* Let $c \in U$ and choose $N \in \mathbb{N}$ with $U_N \subseteq U$. The closure of
$U_N$ lies in
$$F = \{c, r\} \cup \bigcup_{m \ge N} [m + 1/2, m + 1] \times [0, \infty),$$
whose complement in $W$ is the open set
$\{(x, y) \in A : x < N + 1/2\} \cup \bigcup_{m \ge N} (m + 1, m + 3/2) \times [0, \infty)$. The
point $r$ is not in $\operatorname{int} F$, since every $V_M$ contains $(0, M + 3/4) \notin F$.
No boundary point $(m + 1/2, y)$ or $(m + 1, y)$ is in $\operatorname{int} F$, because every
Euclidean ball around it meets the adjacent open wall interval. Thus
$\operatorname{int} \overline{U_N} = U_N$.

*The end $r$.* Exchanging the coordinates and the two ends $c$ and $r$ gives the same for $V_N$.
Hence $W$ is [semiregular](../../properties/semiregular.md). $\blacksquare$
