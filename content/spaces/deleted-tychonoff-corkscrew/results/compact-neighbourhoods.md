---
name: Compact neighbourhoods of ordinary points
status: lean
lean: TopologyByExample.DeletedTychonoffCorkscrew.exists_compact_mem_nhds_chart
order: 20
---
## Statement

In the Tychonoff corkscrew, every ordinary point (every point represented in a plank quadrant
$P_n$) has a compact neighbourhood.

## Proof

Suppose $x$ is represented by a point $y$ in the quadrant $P_n$. Before gluing, every
representative of $x$ has the same coordinates in the deleted Tychonoff plank as $y$, and lies
in one of the quadrants $P_{n-1}$, $P_n$, or $P_{n+1}$, since gluing only identifies points in
adjacent quadrants.

Since the deleted Tychonoff plank is
[weakly locally compact](../../deleted-tychonoff-plank/weakly-locally-compact.md), the point
$y$ has a compact neighbourhood $C$ in the deleted Tychonoff plank. For each
$m \in \{n-1, n, n+1\}$, let $C_m$ and $U_m$ be the copies of $C$ and of $\operatorname{int}(C)$
in the quadrant $P_m$ before gluing, and set $O = U_{n-1} \cup U_n \cup U_{n+1}$. Then $O$ is
open before gluing and contains the entire fibre $q^{-1}(\{x\})$ under the quotient map $q$.

Because the [quotient map $q$ is closed](../../tychonoff-corkscrew/regular.md), the set
$q(O^{\mathrm c})$ is closed, so its complement $W = q(O^{\mathrm c})^{\mathrm c}$ is open.
Since $q^{-1}(\{x\}) \subseteq O$, we have $x \notin q(O^{\mathrm c})$, so $W$ is an open
neighbourhood of $x$. Any point $u \in W$ satisfies $q^{-1}(\{u\}) \subseteq O$, and therefore
$u \in q(C_{n-1}) \cup q(C_n) \cup q(C_{n+1})$. Each $q(C_m)$ is compact as a continuous image
of $C$, so the finite union $q(C_{n-1}) \cup q(C_n) \cup q(C_{n+1})$ is a compact neighbourhood
of $x$. $\blacksquare$
