---
name: 'Cut-point spaces cannot be quasi-H-closed'
kind: implication
hypotheses: [cut-point-space]
conclusion: ~quasi-h-closed
status: lean
lean: TopologyByExample.ForbiddenTriples.not_quasiHClosed_of_cutPointSpace
---
## Statement

No [cut-point space](../properties/cut-point-space.md) is
[quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Suppose $X$ were both. We adapt the [compact case](cut-point-space-implies-not-compact.md).
Every point is [closed or isolated](cut-point-space-open-or-closed.md).
Thus every nonempty proper closed subset contains a closed point, since otherwise
it would also be open. There is a [closed point](cut-point-space-implies-has-closed-point.md)
in $X$. Choose a point $r$ distinct from one such point.

For every closed point $p\ne r$, separate $X\setminus\{p\}$ into two disjoint nonempty
open sets $U_p,V_p$ with $r\in U_p$. Put $D_p=V_p\cup\{p\}$. The set $U_p\cup\{p\}$
is connected, since a closed separation of it would give a closed separation of $X$
by adjoining $D_p$ to the side containing $p$. For a closed point $q\in V_p$, this
connected set lies entirely in $U_q$, so $D_q\subseteq V_p$.

Each $V_p$ contains a closed point. Indeed, choose $z\in V_p$. If $z$ is not closed,
it is isolated. A separation of $X\setminus\{z\}$ therefore has both parts closed in
$X$. One part contains $U_p\cup\{p\}$, so the other is a nonempty closed subset
of $V_p$ and contains a closed point.

Now each $D_p$ is closed and contains the nonempty open set $V_p$. Consequently
every nonempty chain of these sets has
[nonempty intersection](quasi-h-closed-directed-intersections.md). This intersection
is closed and misses $r$, so it contains a closed point $q$. By the nesting above,
$D_q$ is a lower bound of the chain. Zorn's lemma yields a minimal $D_p$,
contradicting the existence of a closed point in $V_p$. $\blacksquare$
