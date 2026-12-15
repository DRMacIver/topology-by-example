---
value: true
status: lean
lean: TopologyByExample.TwoEndedQuadrant.semiregularSpace
---
We show that every open set $U \subseteq Q$ contains, around each point $x \in U$, a regular open
set.

*Quadrant points.* Let $p \in U \cap A$. Choose $r > 0$ such that the closed Euclidean ball
$\overline{B}(p, r)$ lies in $U \cap A$, and let $W = \operatorname{int}_A \overline{B(p, r)}^A$.
Then $p \in W \subseteq \overline{B}(p, r) \subseteq U \cap A$, and $W$ is regular open in $A$.
Because $\overline{B}(p, r)$ is bounded in both coordinates, its complement in $Q$ contains a
neighbourhood of $c$ and a neighbourhood of $r$, so $\overline{B}(p, r)$ is closed in $Q$. Thus
$\overline{W}^Q = \overline{W}^A \subseteq A$, and since $A$ is open in $Q$,
$\operatorname{int}_Q \overline{W}^Q = \operatorname{int}_A \overline{W}^A = W$.

*The end $c$.* Let $c \in U$ and choose $N > 0$ with $U_N \subseteq U$. The closure of $U_N$ lies in
$F = \{c, r\} \cup \{(x, y) \in A : x \ge N\}$, whose complement is open. The point $r$ is not in
$\operatorname{int} F$, because every $V_M$ contains $(0, M + 1) \notin F$ (as $N > 0$). No point
$(N, y)$ is in $\operatorname{int} F$, because every Euclidean ball around $(N, y)$ contains points
with first coordinate less than $N$. Hence $\operatorname{int} \overline{U_N} = U_N$.

*The end $r$.* Exchanging the coordinates and the two ends $c$ and $r$ gives the same for $V_N$.
Thus $Q$ is [semiregular](../../properties/semiregular.md). $\blacksquare$
