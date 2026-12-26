---
value: true
status: lean
lean: TopologyByExample.BernsteinCellFan.strategicKMenger
---
**Bounding compact sets.** For $m\in\mathbb N$ and finite $F\subseteq G$
let $T(m,F)$ consist of $p$, the levels below $m$ and the columns $C_g$
for $g\in F$. This set is compact by [compactness of the cells](sigma-compact.md)
and convergence of the columns.

Every compact set is contained in some $T(m,F)$. Otherwise, from one
violating this assertion choose points at strictly increasing levels,
each time avoiding every column met so far. This is possible since each
point other than $p$ is on at most one column. Every subset of the
chosen points is closed, since it meets each cell and each column in
at most one point and singletons in the cells are closed by the three
openness conditions. This would give an infinite closed discrete
subspace of a compact set.

**The columns inside an open set.** Give $G$ the compact product
topology of its finite discrete factors. For an open neighbourhood
$U$ of $p$ put
$$
L(U)=\{g\in G:C_g\subseteq U\}.
$$
Only finitely many cells can miss $U$ entirely. Otherwise one could
choose a column through missed cells at infinitely many levels,
contradicting convergence to $p$. Avoiding these finitely many cells
specifies a clopen set $V(U)$ of labels. In each remaining cell
the trace of $U$ [misses at most countably many leaves](t2.md).
By injectivity of $e$ and countability of the family of cells,
$E(U)=V(U)\setminus L(U)$ is countable.

**The strategy.** Keep a list of the exceptions $E(U)$ for each
previous selection. In round $n$ let $B_n$ consist of the first $n$
entries on each of the finitely many lists so far, taking the whole
of any shorter list.

For every $n$-tuple of labels, choose a member $U$ of the current
$k$-cover containing $T(n,F)$, where $F$ consists of $B_n$ and the
entries of the tuple. The sets $V(U)^n$ cover $G^n$. Select the
finitely many corresponding $U$'s from a finite subcover and record
their exception lists.

Fix $T(m,F)$. For every sufficiently large $n\ge m$ we have
$n\ge |F|$, and all members of $F$ that ever appear on an exception
list in this play already belong to $B_n$. Take an $n$-tuple containing
$F$, padding it if necessary. Some selected $U$ has the tuple in
$V(U)^n$. Any of its labels in $F$ that could be exceptional belongs
to $B_n$ and hence has its whole column in $U$ anyway. Thus
$T(m,F)\subseteq U$. This suffices by the compact set bound. $\blacksquare$
