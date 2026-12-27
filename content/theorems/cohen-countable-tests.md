---
name: 'Countable tests for infinite intersections in a Cohen extension'
kind: general
status: lean
lean: TopologyByExample.Forcing.PropertyDCohen.principle_extension
---
## Statement

Consider the following *countable test principle*. There are a set $I$
and infinite sets $R_i\subseteq\mathbb N$ for $i\in I$ with the
following property. For every family $(X_i)_{i\in I}$ of subsets of
$\mathbb N$ there is a countable family $\mathcal L$ of subsets of $I$
satisfying two conditions.

* For every $B\in\mathcal L$ there is a $k$ such that for every $n$
  some $i\in B$ satisfies $R_i\cap[k,n)=\varnothing$.
* If $Z\subseteq\mathbb N$ meets $\bigcup_{i\in B}X_i$ infinitely for
  each $B\in\mathcal L$, then $Z$ meets some $X_i$ infinitely.

Let $M$ be a countable transitive model of ZFC satisfying the
[continuum hypothesis](../axioms/ch.md). Adjoining $\omega_2^M$
Cohen reals to $M$ gives a model of the countable test principle.

## Proof

Write $\kappa=\omega_2^M$. Use finite partial functions from
$\kappa\times\omega$ to $\{0,1\}$ ordered by extension and let $G$
be the generic filter. Take $I=\kappa$ and let $R_i$ be the positions
of the ones in the $i$th real. In each row it is dense to set a one
beyond any prescribed position. Thus all the $R_i$ are infinite.

*Matching rows.* Fix a name for the incidence relation of $(X_i)$.
In $M$ assign to each pair $(i,n)$ an antichain of conditions witnessing
$n\in X_i$, so membership means that the filter meets the antichain.
The [nice name argument](cohen-countable-support.md) gives countable
support for each row. The support consists of the real coordinates
mentioned by its witnesses. Thin to $\kappa$ rows with supports forming
a [$\Delta$-system](countable-delta-system-ch.md) with root $D$.

As in the [independent row argument](cohen-independent-submatrix.md),
number the support coordinates and witnesses of each row using
integers. Record the numbers of the root coordinates, all assignments
in the numbered witnesses using numbered coordinates, and which
entries each witness certifies. This information takes only one real
per row. By CH and regularity of $\kappa$ a set $J$ of $\kappa$ rows
has the same record. Matching numbers now transfer witnesses between
any two rows of $J$, fixing root coordinates.

*The tests.* Fix $a\in J$. For a finite condition $t$ supported on the
support of row $a$, let $B_t$ consist of those $i\in J$ for which some
condition of $G$ copies the assignments of $t$ to the corresponding
coordinates of row $i$. Copy only assignments with matching numbers.
There are countably many such patterns $t$ in $M$. The nonempty
$B_t$ form a countable family $\mathcal L$ in $M[G]$.

*Gaps.* Suppose some $p\in G$ extends the root part of $t$. This
holds whenever $B_t$ is nonempty. Take $k$ above every bit position
mentioned in $t$. Fix $n$. Given any condition extending $p$, choose
$i\in J$ outside its finite set of real coordinates, with the support
of row $i$ also avoiding that set off $D$. Only finitely many indices
are forbidden since the parts outside $D$ are pairwise disjoint.
Put zeros on row $i$ in $[k,n)$ and copy $t$ to the matching coordinates.
There is no conflict on the root, and the zeros lie above every
position in the copy. This is a dense requirement below $p$ in $M$.
Hence some $i\in B_t$ has the required gap in $R_i$. In particular
the root condition alone guarantees $B_t\ne\varnothing$.

*Infinite intersections.* Suppose $Z$ meets every test union infinitely.
A nice name for $Z$ has countable support in $M$. Choose $j\in J$
whose row support avoids it off $D$. We show $Z\cap X_j$ is infinite.

Fix a lower bound $l$ and take any $p\in G$. Transfer the part of $p$
on the support of row $j$ to row $a$, obtaining a pattern $t$.
Its root bits already occur in $p$, so $B_t\ne\varnothing$. Choose
$i\in B_t$ and $n>l$ in $Z\cap X_i$. Take witnesses in $G$ for
both memberships. Transfer the witness for $n\in X_i$ to row $a$ and
then to row $j$. This is compatible with $p$. Indeed, each transferred
bit overlapping $p$ came through a matching coordinate at $a$, so the
original witness agrees there with the copy of $t$ in $G$. The
transferred witness also agrees with the witness for $n\in Z$,
since they can overlap only on the fixed root. Their union with $p$
is a condition extending witnesses for both $n\in X_j$ and $n\in Z$.

The set of conditions extending such witnesses for some $n>l$
belongs to $M$. Every $p\in G$ has an extension in it, so it meets
$G$. Indeed, adding all conditions with no such extension gives a
dense set in $M$, and $G$ avoids the added conditions. This proves the
second requirement. $\blacksquare$
