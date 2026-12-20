---
value: false
status: lean
lean: TopologyByExample.OrderedSupports.not_meta
---
Cover the space by the open levels and all $B(i,0)$. From any open
refinement choose a member $W_i$ containing each centre $x_i$ and
choose $k_i$ with $B(i,k_i)\subseteq W_i$. The $W_i$ are distinct
since no member of the cover contains two centres.

There are uncountably many $i$ with the same threshold $n$ and the
same binary prefix of length $n$. Call this set $S$. Choose $x\in S$
approached from below by points of $S$. Indeed, points isolated
from the left have disjoint gaps immediately below them and there
are only countably many such gaps.

For each $t<x$ take the $\prec$-least element $i_t$ of $S\cap(t,x)$.
The set $M$ of these choices is infinite since it is cofinal below
$x$. If $i_t<i_u$, then $i_u$ also belongs to $S\cap(t,x)$, so
$i_t\prec i_u$. Thus $M\in K_n$. But $(n,M)$ belongs to $W_i$ for
every $i\in M$, contradicting point-finiteness. $\blacksquare$
