---
value: true
status: lean
lean: instance
---
*Approximating a mask.* Suppose $A$ fits $u\le1$ and $0<t<u$ is
rational. There is a selected point $(t,B)$ with $A_j\subseteq B_j$
everywhere and equality on any prescribed finite prefix. Indeed, for
$t<s<u$ take a [reference sequence](index.md) $R$ fitting $s$ and containing
$A_j$ on a tail. Far enough out, $|R_j|+1\le c_j(s)<c_j(t)$.
The third selection condition therefore gives a point copying a
sufficiently long prefix of $A$ and omitting at least $R_j$ thereafter.

*The way-below relation.* Given a point in an open set $U$, take a basic
neighbourhood inside $U$ with height bound $r$ and prefix length $n$.
Increase the bound to $u$ still strictly below the point's height,
obtaining a neighbourhood $V$. We show that any ultrafilter containing
$V$ has a limit in $U$.

At each coordinate $j$ exactly one omission set $A_j$ occurs on a
member of the ultrafilter, since $Y_j$ is finite. Thus $A$ satisfies
the prefix conditions of $V$. If $r<0$, the point $(0,A)$ is in $U$
and is a limit. Otherwise $A$ fits $u$, since on a member of the
ultrafilter each individual omission set occurs at height greater
than $u$. Choose rational $r<t<u$ and take $(t,B)$ as above with
agreement through the first $n$ coordinates. This point is in $U$.
Each of its basic neighbourhoods belongs to the ultrafilter, since
it contains all points of $V$ agreeing with $A$ on a sufficiently
long finite prefix.

If an open cover of $U$ had no finite subfamily covering $V$, the
complements of its members together with $V$ would extend to an
ultrafilter without a limit in $U$. Hence $V\ll U$. $\blacksquare$
