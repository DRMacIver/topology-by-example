---
name: Totally disconnected linearly orderable spaces are totally separated
kind: implication
hypotheses: [linearly-orderable, totally-disconnected]
conclusion: totally-separated
status: lean
lean: TopologyByExample.totallySeparatedSpace_of_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_orderTopology"
---
## Statement

Every [totally disconnected](../properties/totally-disconnected.md) [linearly orderable](../properties/linearly-orderable.md) space is [totally separated](../properties/totally-separated.md).

## Proof

Let $X$ carry the order topology of a linear order, and let $x < y$. The interval $[x, y]$ is not connected, so it is covered by two sets $U$ and $V$, open in $X$, whose traces on $[x, y]$ are disjoint and nonempty. Choose $p \in U \cap [x, y]$ and $q \in V \cap [x, y]$; exchanging the roles of $U$ and $V$ if necessary, $p < q$. Let $C$ be the set of points $z$ with $z < p$, or with $z \le q$ and $[p, z] \subseteq U$. We show that $C$ is a clopen lower set containing $p$ and not $q$; then $x \le p$ gives $x \in C$ and $q \le y$ gives $y \notin C$.

*$C$ is a lower set containing $p$ and not $q$.* If $w < z \in C$, then either $w < p$, or $p \le w < z \le q$ and $[p, w] \subseteq [p, z] \subseteq U$. Clearly $p \in C$, and $q \notin C$ because $q \in V \cap [x, y]$, so $q \notin U$.

*$C$ is open.* Points below $p$ have the neighbourhood $(\leftarrow, p) \subseteq C$. Let $z \in C$ with $z \ge p$, so $z \in U \cap [p, q]$ and therefore $z < q$. Since $U$ is open, $[z, d) \subseteq U$ for some $d > z$, and then every $w < \min(d, q)$ lies in $C$: either $w \le z$, or $[p, w] \subseteq [p, z] \cup [z, d) \subseteq U$.

*$C$ is closed.* Let $z \notin C$, so $z \ge p$. If $z > q$, the ray $(q, \rightarrow)$ misses $C$. Otherwise some $w \in [p, z] \subseteq [x, y]$ lies outside $U$, hence in $V$, and $w > p$. If $w < z$, the ray $(w, \rightarrow)$ misses $C$, since every point $t$ in it satisfies $t > p$ and $w \in [p, t] \setminus U$. If $w = z$, then $z \in V$, and since $V$ is open, $(c, z] \subseteq V$ for some $c$ with $p \le c < z$; every $t > c$ lies outside $C$, since either $t \le z$ and $t \in V$, so $t \notin U$, or $t > z$ and $z \in [p, t] \setminus U$. $\blacksquare$
