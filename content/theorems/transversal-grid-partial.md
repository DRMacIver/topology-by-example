---
name: 'Two families of tests for failure of the partial transversal dichotomy'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Grid.partial_tests
---
## Statement

Write $\mathfrak b$ for the [bounding number](bounding-dominating-splitting-numbers.md).
Write $\mathbb N^3$ in rows indexed by pairs $(n,k)$, with entry
coordinate $m$. There is a family of at most $\mathfrak b$ sets, each
meeting every row in a finite set, such that both assertions hold.

* Every choice of one point per row has an infinite subset meeting
  each test in a finite set.
* Every set meeting each test in a finite set meets only finitely
  many rows in an infinite set.

## Proof

Take a [$\mathfrak b$-scale](bounding-scales.md)
$(f_i)_{i<\mathfrak b}$. Its members are strictly increasing,
and the family is unbounded for eventual domination. For $i<j$ we
have $f_i(n)<f_j(n)$ for all sufficiently large $n$.
Use the following tests, for $a\in\mathbb N$ and
$i,j<\mathfrak b$.
$$
\begin{aligned}
 E_{a,i} &= \{(n,k,m)\mid n=a,\ m\le f_i(k)\},\\
 F_{i,j} &= \{(n,k,m)\mid k\le f_i(n),\
                   f_i(n+1)<m\le f_j(n)\}.
\end{aligned}
$$
The displayed upper bounds give finite intersections with each row.
There are at most $\mathfrak b$ tests.

*Keeping a partial choice.* Write the choice as $m=g(n,k)$.
The [recurrence argument](transversal-grid-jumps.md) supplies $\xi<\mathfrak b$
with $g(n,f_\xi(n))\le f_\xi(n+1)$ on an infinite set of $n$. Keep the
points $(n,f_\xi(n),g(n,f_\xi(n)))$ for those $n$. Each test of the first
kind meets them at most once. For $F_{i,j}$ with $i<\xi$ their second
coordinates eventually exceed $f_i(n)$. For $\xi\le i$ their third
coordinates are eventually at most $f_i(n+1)$. Either way only
finitely many points remain in the test.

*Excluding infinite intersections in infinitely many rows.* Suppose
$A$ meets infinitely many rows in infinite sets. If infinitely many
of those rows have the same first coordinate $a$, choose one entry
in each of them. By [unboundedness on an infinite set](transversal-grid-often.md)
some $f_i$ is at least as large as the chosen entries at infinitely
many corresponding $k$. Then $A\cap E_{a,i}$ is infinite.

Otherwise select one such row $(n,k_n)$ at each of infinitely many
distinct first coordinates. Again by unboundedness there is an $i$
such that $k_n\le f_i(n)$ for infinitely many of these $n$. In each
of the latter rows choose an entry $m_n>f_i(n+1)$ in $A$. Another
application of the same lemma gives a $j$ with $m_n\le f_j(n)$
infinitely often. Thus $A\cap F_{i,j}$ is infinite. $\blacksquare$
