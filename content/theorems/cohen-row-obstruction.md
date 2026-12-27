---
name: 'Infinite intersections in a Cohen extension'
kind: general
status: lean
lean: TopologyByExample.Forcing.PsiCohen.noPartition_extension
---
## Statement

Let $M$ be a countable transitive model of ZFC satisfying the
continuum hypothesis, and let $G$ be generic for adding $\omega_2^M$
Cohen reals. The following holds in $M[G]$.

For every family $(X_i)_{i<\omega_2}$ of subsets of $\omega$ there
is a countable $B\subseteq\omega_2$ such that any $Z\subseteq\omega$
meeting every $X_i$ for $i\in B$ in an infinite set also meets
some $X_j$ for $j\notin B$ in an infinite set.

## Proof

Cohen forcing has the countable chain condition and preserves
cardinals. Work in $M$ with a name for the array of sets. As in
the [independent rows argument](cohen-independent-submatrix.md),
choose [nice names with countable supports](cohen-countable-support.md)
for the rows. For each row $i$ and each $n$, its name gives an
antichain of conditions witnessing $n\in X_i$. Thin the supports
to a [$\Delta$-system](countable-delta-system-ch.md) of size $\aleph_2$
with root $R$. Number the coordinates of each support by integers.
Record which numbers occur, the numbering on $R$ and the numbered
finite assignments witnessing each entry in the row. There are at
most $\aleph_1$ such records by the continuum hypothesis. Thin again
to a set $J$ of size $\aleph_2$ on which the record is constant.
The numberings now give bijections of row supports preserving all
witnesses and fixing $R$ pointwise. Choose a countably infinite
$B\subseteq J$ in $M$.

Fix $Z$ in the extension meeting all rows in $B$ infinitely.
Take a nice name for $Z$ with countable support $W$. Choose
$j\in J\setminus B$ whose support meets $W$ only on $R$.
Indeed the parts of the supports outside $R$ are disjoint, so
only countably many meet $W$.

Fix $k\in\omega$ and $p\in G$. We can copy the assignments of
$p$ on the support of $j$ to the corresponding coordinates of
some $i\in B$ in a condition $s\in G$. This requirement is dense
below $p$. Every extension of $p$ uses finitely many coordinates,
so some $i\in B$ has all its coordinates outside the root free
for the copy, and the root assignments already agree.

Choose $n>k$ in $X_i\cap Z$, with witnesses $a,b\in G$ for the
respective memberships. Transport $a$ to a witness $q$ in row $j$.
It agrees with $p$ wherever they overlap since $a$ agrees with
the copy in $s$. It agrees with $b$ since their overlap lies on
$R$, where it agrees with $a$. Thus the union of $p,b,q$ is a
condition extending witnesses for $n\in X_j\cap Z$.

The set of conditions extending such witnesses for some $n>k$
belongs to $M$ and has an element below each $p\in G$. It meets
$G$ because adjoining the conditions with no extension in this
set gives a dense set in $M$, and $G$ avoids those added
conditions. Hence $X_j\cap Z$ contains an integer above each $k$. $\blacksquare$
