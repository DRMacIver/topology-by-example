---
value: true
status: lean
lean: TopologyByExample.DoubleOriginPlane.semiregularSpace
---
A set is *regular open* if it is the interior of its closure. We use the following criterion: if
$V$ is open, $F$ is closed, $V \subseteq F$ and every interior point of $F$ lies in $V$, then
$V \subseteq \operatorname{int}\overline{V} \subseteq \operatorname{int} F \subseteq V$, so $V$ is
regular open. We show that each point has arbitrarily small regular open neighbourhoods.

*A point $z \ne 0$.* Let $0 < \rho < |z|$ and $V = \pi^{-1}(B(z, \rho))$, the open disc about $z$,
and $F = \pi^{-1}(\overline{B}(z, \rho))$, closed. A point of $F$ is not an origin, as
$0 \notin \overline{B}(z, \rho)$; if $F$ is a neighbourhood of a point $w$, then
$\overline{B}(z, \rho)$ is a neighbourhood of $w$ in the plane, so $w \in B(z, \rho)$ and
$w \in V$.

*The origin $0$.* Let $V = V_r$ and $F = \pi^{-1}(D) \setminus (\{0^*\} \cup H^-)$, where
$D = \overline{B}(r) \cap \{y \ge 0\}$; $F$ is closed and contains $V$. If $F$ is a neighbourhood of a
point $p$, then $p \ne 0^*$; if $p = 0$ then $p \in V$, and otherwise $p = w \ne 0$ and $D$ is a
neighbourhood of $w$ in the plane, so $|w| < r$ and $w$ has second coordinate $> 0$, and $w \in V$.

*The origin $0^*$.* The same with $V_r^*$, $D = \overline{B}(r) \cap \{y \le 0\}$ and
$F = \pi^{-1}(D) \setminus (\{0\} \cup H^+)$.

Since the sets used form neighbourhood bases, the regular open sets form a base. $\blacksquare$
