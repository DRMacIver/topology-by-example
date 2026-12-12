---
value: true
status: lean
lean: TopologyByExample.RudinManifold.normal_hausdorff
---
## Proof

The collapse $p$ is continuous, since it is continuous in all the charts.
Distinct points with the same image lie on one lower fibre, so they can
be separated in a common [open chart](locally-n-euclidean.md). This proves
Hausdorffness. The charts also give compact neighbourhoods, so the space
is regular.

For a closed set $S$ write $U_S=D(S\cap A)$ and $L_S=D(S\cap B)$, using
the axis traces in the [definition](index.md). In either square one may
take a countable Euclidean dense subset of any given set without changing
its trace, since the collapse is Euclidean continuous.

First, for disjoint closed sets $S,T$, the intersection $L_S\cap L_T$ is
countable. Otherwise countable dense subsets of their lower portions give a
lower requirement. At the chosen centre $a$ the sequence $f_a(z_n,1/2)$
converges to $(a,-1/2)$ and lies alternately in $S$ and $T$, a contradiction.

Second, $U_S\setminus L_S$ is countable. Cover $J\setminus L_S$ by countably
many open sets $V$ whose closures miss $L_S$, using regularity and second
countability of $J$. If $V\cap U_S$ were uncountable, the part of $S\cap A$
over $V$ would still have uncountable trace, since $V$ is open. A countable
dense subset of that part gives an upper requirement. The points
$f_a(z_n,1/2)$ now belong to $S$, so $(a,-1/2)\in S$. But $a\in\overline V$
and hence $a\notin L_S$.

To separate $S$ from $T$, first cover the complement of $\overline{p(T)}$
in $J\times\mathbb{R}$ by countably many open sets whose closures miss
$\overline{p(T)}$. Their inverse images have closures disjoint from $T$.
Every lower point of $S$ still uncovered has abscissa in
$$
(L_S\cap L_T)\cup(U_T\setminus L_T),
$$
a countable set by the two observations above. The upper square and the
charts centred at those abscissae cover the remaining points of $S$. In
each such chart, use regularity of $M$ and second countability of the
chart to cover its part of $S$ by countably many open sets of $M$ whose
closures miss $T$.

Thus $S$ has a countable open cover $(V_n)$ with closures missing $T$,
and symmetrically $T$ has one $(W_n)$ with closures missing $S$. The open
sets
$$
\bigcup_n\left(V_n\setminus\bigcup_{j\le n}\overline{W_j}\right)
\quad\text{and}\quad
\bigcup_n\left(W_n\setminus\bigcup_{j\le n}\overline{V_j}\right)
$$
are disjoint and contain $S$ and $T$ respectively. $\blacksquare$
