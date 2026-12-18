---
value: false
status: lean
lean: TopologyByExample.SeparableLevels.not_homogeneousSpace
---
## Proof

An ordinary point at level $(0,0)$ has a countable open neighbourhood, and an ordinary point at
level $(1,0)$ has no countable neighbourhood. A homeomorphism carries open sets to open sets and
countable sets to countable sets, so none carries the first point to the second.

*A point at level $(0,0)$.* Let $x$ be the ordinary point of label $u$ at level $(0,0)$. The
coordinate for the pair $(u,u)$ at level $(0,0)$ takes the value $1$ on $x$. Let $U$ be the basic
open set of points at which this coordinate is defined and equal to $1$. A point of level above
$(0,0)$ has bit $0$ at this coordinate, and a boundary point at level $(0,0)$ has it undefined.
Hence $U$ consists of ordinary points at level $(0,0)$, of which there are countably many.

*A point at level $(1,0)$.* Let $z$ be an ordinary point at level $(1,0)$ and let $B$ be a basic
open set containing $z$, prescribing the bits $p(i)$ on a finite set $F$ of coordinates. Choose
$n$ such that no coordinate of $F$ lies at level $k=(0,n+1)$. The bit of $z$ at a coordinate
of level below $(1,0)$ is $0$, so $p(i)=0$ for every $i\in F$ below $k$. The boundary points at
$k$ are the finite changes of the row $r_{0,n}$ at coordinates above $k$. Change $r_{0,n}$ exactly at those coordinates of $F$ above
$k$ where it differs from $p$, and in addition at a coordinate $j$ of level $(1,0)$ outside $F$.
The resulting boundary point lies in $B$: its bits below $k$ are $0$, it prescribes nothing at $k$,
and above $k$ it agrees with $p$ on $F$. There are $\mathfrak c$ choices of the extra
coordinate $j$ among the reserved coordinates of that level, and they give distinct points.
Thus $B$ is uncountable, and $z$ has no countable neighbourhood. $\blacksquare$
