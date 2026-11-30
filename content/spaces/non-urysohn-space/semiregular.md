---
value: true
status: lean
lean: TopologyByExample.NonUrysohn.instSemiregularSpace
---
We use the notation of the definition of the space: the poles $a$ and $b$, the points
$c_n$, $x_{n,m}$ and $y_{n,m}$, and the open sets $A_N$, $B_N$ and $C_{n,M}$, which form
neighbourhood bases at $a$, at $b$ and at $c_n$; the points $x_{n,m}$ and $y_{n,m}$
are isolated.

The singletons of isolated points and the sets $A_N$, $B_N$ and $C_{n,M}$ form
neighbourhood bases at the points of $X$, and they are open, so together they form a base
for the topology. We show that each of them is regular open; then $X$ is
[semiregular](../../properties/semiregular.md). An open and closed set $U$ is regular
open, since $\operatorname{int} \overline{U} = \operatorname{int} U = U$. In every case
we use that an isolated point in the closure of a set lies in the set.

*Singletons of isolated points.* They are closed, as the space is [Hausdorff](t2.md), and
open.

*The sets $C_{n,M}$ are closed.* A point of $\overline{C_{n,M}}$ that is isolated lies in
$C_{n,M}$. The pole $a$ is not in $\overline{C_{n,M}}$, since its neighbourhood $A_{n+1}$
contains no point of the $n$-th column; likewise for $b$, with $B_{n+1}$. A point $c_k$
with $k \ne n$ has the neighbourhood $C_{k,0}$, which lies in the $k$-th column and so
misses $C_{n,M}$.

*The sets $A_N$ are regular open.* As $A_N$ is open, it suffices to show
$\operatorname{int} \overline{A_N} \subseteq A_N$. Let
$x \in \operatorname{int} \overline{A_N}$. If $x$ is isolated, then $x \in A_N$. The pole
$b$ is not in $\overline{A_N}$, since its neighbourhood $B_0$ contains no point $x_{n,m}$
and not $a$. If $x = c_n$, then $\overline{A_N}$ is a neighbourhood of $c_n$, so it
contains some $C_{n,M}$ and hence the isolated point $y_{n,M}$; but $y_{n,M} \notin A_N$,
a contradiction. So $x = a \in A_N$.

*The sets $B_N$ are regular open*, by the same argument with the roles of $a$ and $b$,
and of the points $x_{n,m}$ and $y_{n,m}$, exchanged. $\blacksquare$
