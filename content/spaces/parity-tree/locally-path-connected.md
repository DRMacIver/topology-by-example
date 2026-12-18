---
value: false
status: lean
lean: TopologyByExample.ParityTree.not_locallyPathConnected
---
Write $w[j]$ for the $j$-th child of $w$, $Y_w$ for the cone at $w$
with its focal point removed, and $T_w=\{p_w,r_w^0,r_w^1\}$.

Suppose a path on a closed interval stays in $Y_w$, starts outside
$T_w$ and ends in $T_w$. We will find a closed subinterval with the
same property one level deeper.

The set $T_w$ is closed in $Y_w$. Its complement is the union of
the child cones and the links between them, open in $Y_w$ since it
contains every link forced there by the cones. Consider the first time
$s$ the path meets $T_w$. Each point of $T_w$ has a neighbourhood
omitting the child focal points of at least one parity. Thus for some
$a<s$ the path avoids all focal points of that parity on $[a,s]$.

Choose $j>0$ of the omitted parity so large that the path at $a$ lies
to the left of child $j$. Here the left side consists of the child cones
of indices less than $j$ together with all their incident links in $Y_w$.
Define the right side similarly using indices greater than $j$. The
two sides are disjoint and relatively open in $Y_w$.
Every point of $T_w$ has a neighbourhood in $Y_w$ contained in
$T_w$ together with the right side, by starting its tail beyond $j+1$.
Thus the path visits the right side before $s$.

Let $d$ be the infimum of the times in $[a,s)$ on the right side
and let $c$ be the supremum of the times in $[a,d]$ on the left.
By openness the path meets neither side on $[c,d]$. It also misses
$T_w$ and $q_{w[j]}$, so this interval maps into $Y_{w[j]}$.

The value at $c$ lies in the closure of the left side. It cannot be
in $T_{w[j]}$, since a neighbourhood there can omit the zeroth child
cone of $w[j]$ and hence avoid the link from the left. The value at $d$
lies in the closure of the right side. It must belong to $T_{w[j]}$,
since all other points in $Y_{w[j]}$ have neighbourhoods avoiding the
link to the right. This proves the claimed descent.

Repeating gives nested nonempty closed subintervals. At a time common
to all of them, the address of the path value would have arbitrarily
large length, which is impossible.

At the root $o$, the punctured cone $Y_o$ is open. Every neighbourhood
of $p_o$ contains some $p_{o[j]}$, yet no path in $Y_o$ joins these
points by the argument above. $\blacksquare$
