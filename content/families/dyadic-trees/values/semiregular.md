---
property: semiregular
value: true
status: lean
lean: instance
---
Let $U$ be open. At the tip $p\in U$ choose $T_N\subseteq U$.
The set of points $(s,n)$ with $n\ge c_{N+2}(s)+2$ is open, since
the inequality persists for all three children by the cutoff recursion.
It misses $T_{N+2}$ and contains every point outside $T_N$, since
$c_N(s)-c_{N+2}(s)\ge 2$ by induction on the length of $s$.
Hence $\operatorname{int}\overline{T_{N+2}}$ is a regular open
neighbourhood of $p$ contained in $U$.

Now fix $(s,n)\in U$. Construct a set $W$ starting with this point
alone on its line. On a line $t$ with retained integers $A_t$, take
as candidates on the line $i::t$ all integers in
$$
\bigcup_{k\in A_t}\{2k-1,2k,2k+1\}.
$$
Retain the entire candidate set if all its points belong to $U$,
and otherwise retain none. Use no points on lines outside the subtree
rooted at $s$. Each nonempty $A_t$ is a finite interval of integers,
since the triples for consecutive integers overlap. By openness of $U$,
for each $k\in A_t$ its triple belongs to $U$ for a set of labels $i$
in $\mathcal F$. Intersecting these finitely many sets of labels shows
that $W$ is open.

If $(t,k)\in\overline W$, some integer in $A_t$ lies at distance at most one from $k$.
Indeed, the points failing this condition form an open set disjoint
from $W$. For any such point, omit the finitely many labels occurring
in $s$ so that the next line cannot be the initial line. The children
of two integers at distance at least two have mutual distances at
least two, proving openness.

If $(t,k)\in\operatorname{int}\overline W$, choose a label $i$ outside
$s$ for which all three children are in $\overline W$. Such a label
exists because $\mathcal F$ is proper and contains the cofinite sets.
The integers $2k-1$ and $2k+1$ on that line are each at distance at most one from a
retained integer. The first requires a parent in $A_t\cap\{k-1,k\}$
and the second a parent in $A_t\cap\{k,k+1\}$. Thus $k\in A_t$.

Finally choose $N$ large enough that $n\ge c_N(s)+2$. Intersect $W$
with the open set of points $(t,k)$ satisfying $k\ge c_N(t)+2$.
The resulting open neighbourhood $V$ misses $T_N$, so $p\notin\overline V$.
By the preceding argument $\operatorname{int}\overline V\subseteq W\subseteq U$,
giving the required regular open neighbourhood. $\blacksquare$
