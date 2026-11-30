---
value: false
status: lean
lean: TopologyByExample.ArensFort.not_extremallyDisconnected
---
We find an open set whose closure is not open. Let $E$ be the union of the
columns $C_m$ with $m$ even and $m \ne 0$. It does not contain $p$, which lies in
$C_0$, so it is open.

*The closure of $E$ contains $p$.* A neighbourhood $N$ of $p$ contains all but
finitely many points of each of all but finitely many columns, so it contains
points of $C_m$ for some even $m \ne 0$, and meets $E$.

*The closure of $E$ misses every odd column.* A point $x$ of a column $C_m$ with
$m$ odd is not $p$, so $\{x\}$ is an open set containing $x$, and it misses $E$.

If $\overline{E}$ were open, it would be a neighbourhood of $p$, so it would
contain points of all but finitely many columns. But it contains no point of any
of the infinitely many odd columns. So $\overline{E}$ is not open. $\blacksquare$
