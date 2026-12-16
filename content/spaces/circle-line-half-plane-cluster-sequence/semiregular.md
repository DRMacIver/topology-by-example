---
value: true
status: lean
lean: TopologyByExample.CircleLineHalfPlaneCluster.Space.semiregularSpace
---
Given $x \in W \in \tau$, it suffices to find $V \in \tau$ with $x \in V$ and
$\operatorname{int}_\tau(\overline{V}^\tau) \subseteq W$.

*Case $x \notin D$.* Choose $r > 0$ so that $C = \overline{B}_E(x, r) \subseteq W$ misses $D$.
Then $V = B_E(x, r) \in \tau$ and $E \setminus C \in \tau$, so
$\operatorname{int}_\tau(\overline{V}^\tau) \subseteq C \subseteq W$.

*Case $x \in D$.* The set $F = D \setminus W$ is finite. For each $d_n \in D \cap W$, choose
$r_n \in (0, 1/4)$ with $\overline{B}_E(d_n, r_n) \subseteq W$, and put
$V = \bigcup_{d_n \in W} B_E(d_n, r_n)$ and $C = \bigcup_{d_n \in W} \overline{B}_E(d_n, r_n)$.
Then $V \in \tau$, $C$ is Euclidean-closed since the closed balls are $1/2$-separated, and
$E \setminus (C \cup F) \in \tau$ gives $\overline{V}^\tau \subseteq C \cup F$. No point
$d_m \in F$ lies in the Euclidean interior of $C \cup F$, since every Euclidean ball around $d_m$
meets $H \setminus \{d_m\}$ within distance $1/4$ of $d_m$, outside $C \cup F$. Hence
$\operatorname{int}_\tau(\overline{V}^\tau) \subseteq C \subseteq W$. $\blacksquare$
