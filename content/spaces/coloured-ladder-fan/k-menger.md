---
value: true
status: lean
lean: TopologyByExample.Coloured.kMenger
---
Let $(\mathcal U_m)_{m\in\mathbb N}$ be a sequence of $k$-covers.

*Finite choices within one cover.* Given a $k$-cover $\mathcal U$,
a compact $K$ and $r\in\mathbb N$, there is a finite
$\mathcal V\subseteq\mathcal U$ all of whose members contain $K$
and such that each $B\subseteq I$ with $|B|\le r$ lies in one
member of $\mathcal V$.

For $r=0$ choose one member containing $K$. Suppose the assertion
holds for $r$. Apply it to $K\cup\{x\}$ for each point $x$,
obtaining a finite family $\mathcal V_x$ with intersection $W_x$,
an open neighbourhood of $x$. By
[relative compactness of $I$](sigma-relatively-compact.md) finitely
many $W_x$ cover $I$. Take the union of the corresponding families
$\mathcal V_x$. If $1\le |B|\le r+1$, one chosen $W_x$ contains a
point of $B$, and one member of $\mathcal V_x$ contains all the other
points of $B$. That member contains $B$ and $K$. For $B=\varnothing$
use any member of the union.

*Choices across the covers.* For each $m$ form the family
$$
\mathcal E_m=\{I\setminus U: U\in\mathcal U_m,\ p_n\in U
                         \text{ for every }n\le m\}.
$$
Each omission is countable, since $U$ contains $p_0$ and an
uncountable omission would meet some support of colour zero in
infinitely many points.

For each finite $F\subseteq I$ the set
$$
K_{m,F}=\{p_n:n\le m\}\cup
       \bigcup_{i\in F}\left(A_i\cup\{p_{t_i}\}\right)
$$
is compact. Indeed an open set containing $p_{t_i}$ covers all but
finitely many points of $A_i$. Apply the first step with
$\mathcal U_m$, $K_{m,F}$ and $r=m$. The resulting finite family
of omissions in $\mathcal E_m$ contains, for each $B\subseteq I$
of size at most $m$, a set disjoint from
$B\cup\bigcup_{i\in F}A_i$.

The [simultaneous choice property](index.md) now gives finite
$\mathcal S_m\subseteq\mathcal E_m$ with the following property.
For every finite $F\subseteq I$ and $k,N\in\mathbb N$ there is an
$m\ge N$ such that for each $B\subseteq I$ of size at most $k$
some member of $\mathcal S_m$ misses $B\cup\bigcup_{i\in F}A_i$.
For each selected omission choose a corresponding member of
$\mathcal U_m$ containing every $p_n$ with $n\le m$.

*Covering a compact set.* Let $K$ be compact. As in the
[proof of failure of $\sigma$-compactness](sigma-compact.md), there
is an $N$ bounding the indices of the $p_n$ in $K$. The set $K\cap I$
is countable and meets every support of colour greater than $N$
in a finite set. By the [covering condition](index.md) there are
finite $F,B\subseteq I$ with
$K\cap I\subseteq B\cup\bigcup_{i\in F}A_i$.
Use the simultaneous choice property with these $F,N$ and $k=|B|$.
At the resulting $m$ one chosen member contains $K\cap I$ and
all $p_n$ in $K$. $\blacksquare$
