---
value: true
status: lean
lean: TopologyByExample.RudinDiagonal.normal_hausdorff
---
## Proof

Distinct points with different images under $p$ have disjoint
neighbourhoods by continuity of $p$. Distinct points with equal
images lie in one [open chart](locally-n-euclidean.md), so the space
is Hausdorff. The charts give compact neighbourhoods, hence
[regularity](../../theorems/t2-weakly-locally-compact-implies-regular.md).

For a closed set $S$ put $U_S=D(S\cap A)$ and $L_S=D(S\cap B)$ with
the notation of the [definition](index.md). Taking a countable dense
subset in the ordinary Euclidean topology of either part leaves
its trace unchanged.

*Lower traces.* If $S,T$ are disjoint and closed, $L_S\cap L_T$ is
countable. Otherwise countable dense subsets of their lower parts
give a lower requirement. Its selected points alternate between
$S$ and $T$ and converge to the same point, since every translation
sends the midpoint to the prescribed depth. Closedness gives a
contradiction.

*Upper traces.* For closed $S$ the set $U_S\setminus L_S$ is
countable. Cover $J\setminus L_S$ by countably many open sets whose
closures miss $L_S$. If such a set $V$ met $U_S$ uncountably, the
part of $S\cap A$ over $V$ would have uncountable trace since $V$
is open. A countable Euclidean dense subset of that part gives an
upper requirement. Its selected points converge to a lower point
of $S$ with abscissa in $\overline V$, contradicting the choice of $V$.

*Separation.* For disjoint closed $S,T$, cover the complement of
$\overline{p(T)}$ by countably many open sets with closures disjoint
from $\overline{p(T)}$, using the metric and second countability of
$J\times\mathbb R$. Their inverse images have closures missing $T$.
Any lower point of $S$ left uncovered has abscissa in
$$
(L_S\cap L_T)\cup(U_T\setminus L_T),
$$
a countable set. The upper square and the charts centred at these
abscissae cover the remaining points of $S$. Each chart is second
countable, so its part of $S$ admits a countable cover by open sets
of $M$ whose closures miss $T$, by regularity.

Thus there are open sets $V_n$ covering $S$ whose closures miss $T$.
Exchanging the roles of $S$ and $T$ gives open sets $W_n$ covering
$T$ whose closures miss $S$. Include empty sets as needed. The sets
$$
\bigcup_n\left(V_n\setminus\bigcup_{j\le n}\overline{W_j}\right),
\qquad
\bigcup_n\left(W_n\setminus\bigcup_{j\le n}\overline{V_j}\right)
$$
are disjoint open neighbourhoods of $S$ and $T$. $\blacksquare$
