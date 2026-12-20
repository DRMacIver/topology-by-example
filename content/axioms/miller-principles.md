---
name: Reaping, grouping and simultaneous approximation
lean: TopologyByExample.SelectionPrinciples.MillerPrinciples
consistency: 'The countable support iteration of Miller forcing of length $\omega_2$ over a model of CH satisfies all three statements.'
references:
  - source: zdomskyy-2018-menger
    locator: 'Theorem 1.1 and the proof in §2'
    note: 'consistency argument for Menger productivity in the Miller model, including the finite approximation lemma.'
---
## Statement

Consider the following three statements about subsets of $\mathbb N$.

* **Reaping.** Some family of at most $\aleph_1$ infinite subsets of $\mathbb N$ reaps
  every $E\subseteq\mathbb N$. That is, some member of the family is
  contained in $E$ or disjoint from $E$.
* **Grouping.** Let $\mathcal D$ be a collection of at most $\aleph_1$
  families of subsets of $\mathbb N$. Suppose that for each
  $\mathcal A\in\mathcal D$ and $f\in\mathbb N^{\mathbb N}$ there is
  an $A\in\mathcal A$ containing $[n,f(n)]$ for arbitrarily large $n$.
  There is an infinite set $C\subseteq\mathbb N$ such that each $\mathcal A\in\mathcal D$
  has a member containing all but finitely many elements of $C$.
* **Simultaneous approximation.** Assign to each sequence $a=(a_n)$
  of subsets of $\mathbb N$ a set $F(a)\subseteq\mathbb N^{\mathbb N}$
  of size at most $\aleph_1$. There is a single $d\in\mathbb N^{\mathbb N}$
  such that for each $x\subseteq\mathbb N$ one can choose $a$ so that
  every $b\in F(a)$ has an index $n$ with
  $$
  b(n)<d(n)\quad\text{and}\quad x\cap[0,b(n))=a_n\cap[0,b(n)).
  $$

All three hold in the [Miller model](../theorems/miller-model.md).
Together they give
[$\mathfrak b=\aleph_1<\mathfrak d$](../theorems/miller-principles-cardinals.md),
so they cannot all hold under [CH](ch.md).
The first two give [pointwise bounds](../theorems/miller-menger-pointwise-bounds.md)
for functions on Menger spaces with open sublevel sets in each coordinate.
The third lets one use such bounds for
the two coordinates of a [product](../theorems/miller-menger-products.md)
simultaneously.
