---
value: true
status: lean
lean: TopologyByExample.RigidLineRows.semiregularSpace
---
Let $V$ be open. A point of $D$ in $\overline V$ belongs to $V$, since it is isolated. So
$\operatorname{int}\overline V=V$ if the following hold: $V$ contains every $a\in J$ such that $V$ contains almost all
points of both rows of $a$, and $V$ contains $\infty_i$ if it contains all but finitely many rows of index $i$.

For $d\in D$ the set $\{d\}$ has these properties.

*Points of $J$.* Let $U$ be an open set containing $a\in J$. Let $V$ consist of $U\cap J$ and the points
$(b,n,i)\in U$ with $b\in U$ and $n\ne0$. This is an open set with $a\in V\subseteq U$. If $V$ meets a row of $b$, then
$b\in V$. No row is contained in $V$, and there are infinitely many rows. So $V$ is regular open.

*The points $\infty_i$.* Let $U$ be an open set containing $\infty_i$. Let $V$ consist of $\infty_i$ and the points of
$U\cap D$ of index $i$. This is an open set. It contains no points of index $1-i$, so both conditions hold, and $V$ is
regular open. $\blacksquare$
