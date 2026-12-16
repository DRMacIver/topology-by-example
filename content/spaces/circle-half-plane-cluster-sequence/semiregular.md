---
value: true
status: lean
lean: TopologyByExample.CircleHalfPlaneCluster.Space.semiregularSpace
---
Given $x \in W$ with $W \in \tau$, it suffices to find $V \in \tau$ with $x \in V$ and
$\operatorname{int}_\tau(\overline{V}^\tau) \subseteq W$, since
$\operatorname{int}_\tau(\overline{V}^\tau)$ is then regular open and lies between $x$ and $W$.

*Case $x \notin D$.* Since $D$ is Euclidean-closed, choose $r > 0$ so that the closed Euclidean ball
$C = \overline{B}_E(x, r)$ lies in $W$ and misses $D$. Then $V = B_E(x, r) \in \tau$, and
$E \setminus C \in \tau$ because it contains all of $D$. Thus $\overline{V}^\tau \subseteq C$, so
$\operatorname{int}_\tau(\overline{V}^\tau) \subseteq C \subseteq W$.

*Case $x \in D$.* The set $F = D \setminus W$ is finite. For each $d_n \in D \cap W$, choose
$r_n \in (0, 1/4)$ so that $\overline{B}_E(d_n, r_n) \subseteq W$. Put
$V = \bigcup_{d_n \in W} B_E(d_n, r_n)$ and $C = \bigcup_{d_n \in W} \overline{B}_E(d_n, r_n)$.
Then $V \in \tau$ with $x \in V$, and $C$ is Euclidean-closed because the closed balls are
$1/2$-separated. Since $E \setminus (C \cup F)$ is Euclidean-open and misses $D$, it belongs to
$\tau$, giving $\overline{V}^\tau \subseteq C \cup F$. No point $d_m \in F$ lies in the Euclidean
interior of $C \cup F$, because every Euclidean ball around $d_m$ contains points of $H$ outside
$\{d_m\}$ at distance less than $1/4$ from $d_m$, which miss both $F$ and $C$. Since $\tau$ is
coarser than the Euclidean topology,
$\operatorname{int}_\tau(\overline{V}^\tau) \subseteq C \subseteq W$. $\blacksquare$
