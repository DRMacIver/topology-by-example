---
value: true
status: lean
lean: TopologyByExample.TwoEndedQuadrant.embeddedArcConnected
---
We show that any two distinct points of $Q$ are joined by an embedded arc.

*Two quadrant points.* Distinct points $p, q \in A$ are joined by the straight-line segment
$t \mapsto (1 - t) p + t q$ in $A$, which is a continuous injection from $I$ into the Hausdorff
space $A$, hence an embedding into $A$ and therefore into $Q$.

*A quadrant point and an end.* For $p = (x, y) \in A$ and $c$, define $\gamma : I \to Q$ by
$\gamma(t) = (x + t / (1 - t), y)$ for $t < 1$ and $\gamma(1) = c$. Then $\gamma$ is continuous and
injective, and its image lies in the Hausdorff subspace $Q \setminus \{r\}$, so $\gamma$ is an
embedding. Reversing $\gamma$ joins $c$ to $p$, and exchanging coordinates and ends handles pairs
involving $r$.

*The two ends.* Define $\gamma : I \to Q$ by $\gamma(0) = c$, $\gamma(1) = r$,
$\gamma(t) = ((1/2 - t)/t, 0)$ for $0 < t \le 1/2$, and $\gamma(t) = (0, (t - 1/2)/(1 - t))$ for
$1/2 \le t < 1$. Then $\gamma$ is continuous and injective, and its image lies in the subspace
$S = \{c, r\} \cup ([0, \infty) \times \{0\}) \cup (\{0\} \times [0, \infty))$. In $S$, the traces
of $U_0$ and $V_0$ are disjoint, and every point of $A$ is Hausdorff-separated from every other
point of $Q$, so $S$ is Hausdorff. Hence $\gamma$ is an embedding into $S$ and therefore into $Q$.
Reversing $\gamma$ joins $r$ to $c$. $\blacksquare$
