---
value: true
status: lean
lean: instance
---
First consider a union $D$ of any selection of the squares in the
plane. Suppose a nonempty open rectangle $U\times V$ lies in
$\overline D$. It meets a selected square $W_n\times W_n$, say at
$(a,b)$. For each $u\in U$, the point $(u,b)$ lies in $\overline D$.
Testing neighbourhoods of the form $O\times W_n$ shows that every
neighbourhood $O$ of $u$ meets $W_n$, since no other selected square
meets $G\times W_n$. Hence $U\subseteq\overline{W_n}$. As $U$ is open
and $W_n$ regular open, $U\subseteq W_n$. The same argument using
$a$ gives $V\subseteq W_n$. Thus every such rectangle lies in $D$,
so $D$ is regular open.

On the open plane, taking the trace of a set commutes with both
closure and interior. Each $B_f$ therefore agrees with the interior
of its closure on the plane, and both sets contain $p$. This proves
regular openness at the apex.

The plane itself has a basis of regular open rectangles by
[semiregularity of the Golomb space](../golomb-space/semiregular.md).
At a plane point we may choose these rectangles inside an open set
disjoint from a neighbourhood of $p$, by [Hausdorffness](t2.md).
Their closures miss $p$, so they remain regular open in the fan.
$\blacksquare$
