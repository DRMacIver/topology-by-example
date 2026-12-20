---
name: Selecting from a sequence of omega covers
kind: general
concerns: {properties: [t1, omega-lindelof]}
status: lean
lean: TopologyByExample.SelectionPrinciples.omegaGamma_iff_selectionS1
---
## Statement

In a [$T_1$ space](../properties/t1.md) $X$, the following conditions are equivalent.

1. Every open [$\omega$-cover](gamma-and-omega-covers.md) contains a $\gamma$-cover.
2. From each term of any sequence of open $\omega$-covers one can
   choose one member so that the family of chosen sets is a $\gamma$-cover.

The second condition is the [selection principle](selection-principles.md)
$S_1(\Omega,\Gamma)$.

## Proof

Apply the second condition to a constant sequence to get the first.
For the converse suppose the first holds. We prove a diagonal selection
fact. Suppose $(G_{n,m})_{n,m\in\mathbb N}$ are open and, for each $n$,
each point belongs to $G_{n,m}$ for all sufficiently large $m$.
We shall choose $m_n$ so that each point belongs to $G_{n,m_n}$ for
all sufficiently large $n$.

For finite $X$, one can take $G_{n,m_n}=X$ in each row. Otherwise
choose distinct $x_0,x_1,\ldots$ in $X$. Form the open sets
$$
W_{k,m}=\left(\bigcap_{n\le k}G_{n,m}\right)\setminus\{x_k\}.
$$
Each is proper. Given a finite set, take $x_k$ outside it and then
$m$ large enough for the first $k+1$ rows to contain the set.
Thus the $W_{k,m}$ form an $\omega$-cover. Pass to a $\gamma$-subcover
and assign one representing pair $(k,m)$ to each of its members.
For each fixed $k$ only finitely many members can be assigned that
index, since all of them miss $x_k$.

For row $n$ choose a member with index $k\ge n$ and take its second
index for $m_n$. Each point misses only finitely many members of
the subcover. Once $n$ exceeds all their assigned first indices,
the chosen member contains the point, and so does $G_{n,m_n}$.

Now take a $\gamma$-subcover from each given $\omega$-cover and make
a row of distinct members of that subcover. The diagonal choice works.
Its range is infinite since any proper set used infinitely often
would omit a point infinitely often. $\blacksquare$
