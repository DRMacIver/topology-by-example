---
value: true
status: lean
lean: TopologyByExample.OrientationSpace.almostHereditarilyLindelof
---
First consider an arbitrary collection of finite sets $s_i$.
We can retain countably many indices so that every finite set $F$
disjoint from some $s_i$ is disjoint from a retained one.

Indeed, for $|F|\le n$ finitely many indices suffice. Ignore the empty
collection and keep one $s_i$. For $n=0$ this suffices. For $n>0$,
for each $e\in s_i$ use induction with bound $n-1$ on the subcollection
of sets omitting $e$. If $F$ meets $s_i$ at $e$ and misses some
$s_j$, then $s_j$ omits $e$. The selection there supplies a set
missing $F\setminus\{e\}$ as well as $e$. Now take the union of the
selections over $n$.

Given an open family, for each point $x$ of its union choose a member
$U_x$ and a basic neighbourhood $B_{s_x}\subseteq U_x$ of $x$.
Apply the preceding argument to the $s_x$. Let $M$ be the countable
set of targets of all the retained arrows. Select the corresponding
$U_x$ and also $U_x$ for every $x\in M$ in the union.

For a point $x$ of the union outside $M$, the reverses of the extra
arrows at $x$ form a finite set missing $s_x$. Hence some retained
$s_y$ misses them too. No arrow of $s_y$ ends at $x$, so none is
reversed by an outgoing arrow from $x$. The
[closure criterion](index.md) gives $x\in\overline{B_{s_y}}\subseteq
\overline{U_y}$. $\blacksquare$
