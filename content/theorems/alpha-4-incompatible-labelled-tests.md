---
name: 'Incompatible $\alpha_4$ selections from a labelled almost-disjoint family'
kind: general
concerns:
  properties: [alpha-4, sequential]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.tests_zfc
---
## Statement

There are two families of tests on $D=\mathbb N^2$ satisfying
[all four conditions for the paired matrices](../families/paired-alpha-matrices/index.md).
In particular, both sides admit infinite selections through infinitely
many rows, but no infinite row-finite selection works on both sides.

## Proof

Choose a [labelled maximal almost-disjoint family](countable-slicing-of-mad-family.md)
$\mathcal M$ on $\mathbb N$. The *support* of $X\subseteq\mathbb N$
consists of the members of $\mathcal M$ meeting $X$ infinitely. If
$X$ is *positive*, meaning it has infinite support, then its support
contains infinitely many members of each label.

Reserve distinct members $B_n$ of label $2$. Give all members of
label $0$ to side $0$ and the remaining unreserved members to side
$1$. Thus each side includes a whole label class. Inject row $n$
into $B_n\setminus\bigcup_{j<n} B_j$, which is infinite by almost
disjointness. These images are disjoint, so we may identify $D$ with
the resulting subset of $\mathbb N$. On each side take as tests the
traces on $D$ of the members given to it.

**Rows and selections.** Every row meets each test only finitely.
Fix one side and let $X=\bigcup_n S_n$ where each $S_n$ is infinite
and meets each test on that side only finitely. If only finitely many
tests on that side meet $X$ infinitely, remove them from $X$. The
remainder is admissible and still contains almost all of each $S_n$.

Otherwise choose distinct tests $A_n$ on that side meeting $X$
infinitely. Put
$$
W=\bigcup_n\left((A_n\cap X)\setminus\bigcup_{j\le n} S_j\right).
$$
Every term is infinite, so $W$ is positive. Each $S_j$ meets $W$
in a finite set, since only terms with $n<j$ can contribute. A member
of the opposite side meets $W$ infinitely. Its intersection with $W$
is admissible on the original side by almost disjointness, and meets
infinitely many $S_j$.

**Incompatibility.** A row-finite set meets $B_n$ only in rows
$0,\ldots,n$, hence in a finite set. If it passes both systems of
tests, maximality of $\mathcal M$ forces it to be finite.

**The closure condition.** The copy of $D$ is positive since its
support contains every $B_n$. The decreasing sets
$Q_n=D\setminus\bigcup_{j\le n} B_j$ are still positive. Take a
[positive pseudointersection](countable-slicing-of-mad-family.md)
$E$ and intersect it with $Q_0$. It is still positive, misses the
corner and meets each row finitely.

Suppose $U_i$ contains almost all of every admissible set on side $i$.
In particular it contains almost all of each opposite test, so
$D\setminus U_i$ has finite support. The union of the two complements
also has finite support and cannot cover $E$. This proves the last
condition. $\blacksquare$
