---
value: true
status: lean
lean: TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.semiregularSpace
---
Given $x \in W \in \tau$, it suffices to find $V \in \tau$ with $x \in V$ and
$\operatorname{int}_\tau(\overline{V}^\tau) \subseteq W$. Use the maximum metric
$d((x_1, y_1), (x_2, y_2)) = \max(|x_1 - x_2|, |y_1 - y_2|)$ on $E$.

*Case $x \notin D \cup \{z\}$.* Choose $r \in (0, 1/4]$ so that $C = \overline{B}_E(x, r) \subseteq W$
misses $D \cup \{z\}$; since $B = [1, 2] \times \{0\}$ has width $1$ and $C$ covers an
$x$-interval of width at most $1/2$, $B \setminus C$ is infinite. Put $V = B_E(x, r) \in \tau$.
Then $E \setminus (C \cup \{z\}) \in \tau$ gives $\overline{V}^\tau \subseteq C \cup \{z\}$.
Moreover, $z \notin \operatorname{int}_\tau(\overline{V}^\tau)$, since any $\tau$-open set
containing $z$ contains all but finitely many points of $B$ whereas $C \cup \{z\}$ omits
infinitely many. Thus $\operatorname{int}_\tau(\overline{V}^\tau) \subseteq C \subseteq W$.

*Case $x \in D$.* The set $F = D \setminus W$ is finite. For each $d_n \in D \cap W$, choose
$r_n \in (0, 1/4)$ with $\overline{B}_E(d_n, r_n) \subseteq W$, and set
$V = \bigcup_{d_n \in W} B_E(d_n, r_n)$ and $C = \bigcup_{d_n \in W} \overline{B}_E(d_n, r_n)$.
Then $V \in \tau$, $C$ is Euclidean-closed and misses $B \cup \{z\}$, and
$E \setminus (C \cup F) \in \tau$ gives $\overline{V}^\tau \subseteq C \cup F$. No $d_m \in F$
lies in the Euclidean interior of $C \cup F$, so
$\operatorname{int}_\tau(\overline{V}^\tau) \subseteq C \subseteq W$.

*Case $x = z$.* If $W = E$, take $V = E$. Otherwise $E \setminus W$ is nonempty and
Euclidean-closed. Choose $r_z \in (0, 1/4)$ with $\overline{B}_E(z, r_z) \subseteq W$, and for
each $b \in B \cap W$ set $r(b) = \min(1/4, d(b, E \setminus W) / 2) > 0$. Put
$$V = B_E(z, r_z) \cup \bigcup_{b \in B \cap W} B_E(b, r(b)).$$
Then $V \in \tau$ (every point of $V$ has distance at least $1/2$ from $D$, and
$B \setminus V = B \setminus W$ is finite), and its Euclidean closure $\overline{V}^E$ is
$\tau$-closed (its complement contains $D$ and misses $z$), so
$\overline{V}^\tau \subseteq \overline{V}^E$. Suppose $u \in \overline{V}^E \setminus W$. Then
$u \notin \overline{B}_E(z, r_z)$; for any $b \in B \cap W$ and $v \in B_E(b, r(b))$,
$d(b, u) \le d(b, v) + d(v, u) < d(b, u) / 2 + d(v, u)$, so $d(b, u) < 2 d(v, u)$, which forces
$u \in \overline{B}^E = B$. Write $u = (u_1, 0) \in B \setminus W$. For any $\varepsilon \in (0, 1/4]$,
the point $q = (u_1, \varepsilon/2) \in H$ satisfies $d(q, u) = \varepsilon/2$, yet
$B_E(q, \varepsilon/4)$ is disjoint from $V$: every $v \in B_E(z, r_z)$ has
$d(q, v) > 1 - \varepsilon/2 - 1/4 > \varepsilon/4$, and every $v \in B_E(b, r(b))$ for
$b = (b_1, 0) \in B \cap W$ has
$d(q, v) \ge \max(|u_1 - b_1|, \varepsilon/2) - |u_1 - b_1|/2 \ge \varepsilon/4$. Thus
$q \notin \overline{V}^E$, so $u \notin \operatorname{int}_E(\overline{V}^E)$. Hence
$\operatorname{int}_\tau(\overline{V}^\tau) \subseteq W$. $\blacksquare$
