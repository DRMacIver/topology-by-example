---
name: A diagonal argument with cluster points in countably compact $\Delta$-spaces
kind: general
concerns: {properties: [delta-set-space, countably-compact]}
status: lean
lean: TopologyByExample.DeltaSetSpace.LongFamily.impossible
---
## Statement

Let $X$ be a [countably compact](../properties/countably-compact.md)
[$\Delta$-space](../properties/delta-set-space.md), and $I$ a nonempty
well-ordered set. Suppose every sequence in $I$ has a strict upper
bound in $I$, and so does the range of every map
$I_i^{\mathbb N}\to I$ where $I_i=\{j\in I:j\le i\}$.

If $(C_i)_{i\in I}$ are closed subsets of $X$ with
$\bigcap_{i\le j}C_i\ne\emptyset$ for each $j\in I$, then
$\bigcap_{i\in I}C_i\ne\emptyset$.

## Proof

Suppose the total intersection is empty. Choose
$x_j\in\bigcap_{i\le j}C_i$ and, for each $y\in X$, choose
$r(y)\in I$ with $y\notin C_{r(y)}$.

For each sequence $s:\mathbb N\to I$ choose a cluster point $t(s)$
of $(x_{s(n)})_n$. For each point $y$ obtained this way, let $b(y)$
be the least $i\in I$ such that $y=t(s)$ for some sequence $s$
with $s(n)<i$ for every $n$. Assign $b(y)$ arbitrarily elsewhere.

For each $\delta\in I$ admitting a strictly increasing sequence
below it cofinal in $\delta$, fix one such sequence $H_\delta$.
For each $i\in I$, define $f_i:X\to\mathbb N$ by choosing
$$
i<H_{b(y)}(f_i(y))
$$
whenever $i<b(y)$ and $H_{b(y)}$ is defined. Put $f_i(y)=0$ in
the remaining cases. Choose a [majorant](delta-set-space-majorants.md)
$g_i\ge f_i$ with closed sublevel sets.

Every natural-valued map on $I$ has an unbounded fibre, since a
sequence of bounds for all its fibres would itself have a bound.
Apply this to $j\mapsto g_i(x_j)$ to choose $n_i$ with
$g_i(x_j)=n_i$ for unboundedly many $j$. Apply it again to
$i\mapsto n_i$ to obtain $k$ with $n_i=k$ for unboundedly many $i$.
Thus we can choose $a(i)\ge i$ and $z(i,j)\ge j$ such that
$$
g_{a(i)}(x_{z(i,j)})\le k
$$
for every $i,j\in I$.

Now build a strictly increasing sequence $d$ in $I$. Start anywhere.
Given $d(n)=j$, choose $d(n+1)$ strictly above all the indices
$$
j,\quad a(j),\quad z(i,j)\ (i\le j),\quad r(t(s))\ (s\in I_j^{\mathbb N}).
$$
The assumed bounds suffice. In particular the indices $z(i,j)$ are
the range of $s\mapsto z(s(0),j)$ on $I_j^{\mathbb N}$.

Let $\delta$ be the least strict upper bound of $d$, so $H_\delta$
is defined. Fix $m$ and put
$$
s(n)=z(d(m),d(m+n)),\qquad y=t(s).
$$
Then $d(m+n)\le s(n)<d(m+n+1)$. We claim $b(y)=\delta$.
Certainly $b(y)\le\delta$. Also $y$ lies in every $C_i$ for
$i<\delta$, since the sequence $(x_{s(n)})_n$ is eventually
in that closed set. Hence $r(y)\ge\delta$. If $b(y)<\delta$,
we could write $y=t(s')$ with all indices of $s'$ at most $d(j)$
for some $j$. The construction gives $r(y)<d(j+1)$, a contradiction.

Finally $g_{a(d(m))}(y)\le k$, since all the points $x_{s(n)}$
lie in that closed sublevel set. As $a(d(m))<d(m+1)<\delta$, we have
$$
d(m)\le a(d(m))<H_\delta(f_{a(d(m))}(y))\le H_\delta(k).
$$
This holds for every $m$, contradicting the minimality of $\delta$
because $H_\delta(k)<\delta$. $\blacksquare$
