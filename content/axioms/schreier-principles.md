---
name: Selection principles for Schreier sets
lean: TopologyByExample.Schreier.Principles
consistency: All three assertions hold after the countable support iteration of Laver forcing of length $\omega_2$ over a model of CH.
references:
  - source: miller-tsaban-laver
    locator: '§3, before Theorem 3.2 and Lemmas 3.3 and 3.5'
    note: 'consistency via the Laver model. This gives the model, the bounding number and the related small subfamily theorem for splitting. The proof for finite sets is given in Selection principles for Schreier sets in the Laver model.'
---
## Statement

Write $\mathcal S$ for the family consisting of $\varnothing$ and
the nonempty finite $a\subseteq\mathbb N$ satisfying $|a|\le\min a$.
Call its members *blocks*. A *test* is a family of blocks containing,
for each $m$, some block disjoint from $\{0,\ldots,m\}$. In particular
a family containing the empty block is a test.

A collection of families of blocks *meets the tests* if for every
sequence of tests there is one family in the collection meeting each
test in the sequence. A collection $\mathcal F$ of subsets of
$\mathbb N$ *captures the tests* if
$\{\{a\in\mathcal S:a\subseteq B\}:B\in\mathcal F\}$ meets the tests.

The **selection principles for Schreier sets** are the following three
assertions taken together.

* Suppose a collection meets the tests, and each family in the
  collection is closed under unions of two of its members whenever
  the union belongs to $\mathcal S$. Some subcollection of size
  at most $\aleph_1$ meets the tests.
* For each $\mathcal F$ of size at most $\aleph_1$ capturing the tests
  there is a function $d\in\mathbb N^{\mathbb N}$ such that whenever
  $g(n)>d(n)$ for every $n$, some $B\in\mathcal F$ contains $g(n)$
  for all sufficiently large $n$.
* The [bounding number](bounding-number-aleph-one.md) $\mathfrak b$
  exceeds $\aleph_1$.

The first assertion can equally be written using an injective coding
of blocks by integers, by identifying each family with its set of
codes. All three hold in the [Laver model](../theorems/schreier-laver-model.md).
The last fails under [CH](ch.md). The conjunction yields a
[criterion for the Pytkeev property](../theorems/schreier-strong-fan-pytkeev.md).
