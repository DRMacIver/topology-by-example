---
value: false
status: lean
lean: TopologyByExample.SeparableLevels.not_countablePiWeight
---
## Proof

Suppose that $\mathcal B$ is a countable family of nonempty open sets such that every nonempty
open set contains a member. Choose for each member $U$ a basic open set $B_U$ inside it, prescribing bits
on a finite set of coordinates. The union of these finite sets is countable, so some coordinate
$j$ lies outside all of them.

Let $V$ be the set of points at which $j$ is defined and equal to $1$. It is nonempty, since
some ordinary point of level $(0,0)$ has bit $1$ at $j$. Some member $U$ of $\mathcal B$ lies in
$V$, and then so does $B_U$. By independence of the columns,
some ordinary point of level $(0,0)$ lies in $B_U$ and has bit $0$ at $j$, because $j$ is not
prescribed by $B_U$. This point is not in $V$, a contradiction. $\blacksquare$
