---
name: Choosing a family of branches for eventual selection
kind: general
concerns: {properties: [strictly-frechet-urysohn]}
status: lean
lean: TopologyByExample.PsiPartitions.exists_selecting_set
---
## Statement

There is a set $T\subseteq 2^{\mathbb N}$ of size
[$\mathfrak t$](../axioms/tower-number-aleph-one.md) with the
following selection property. Suppose $G_{n,m}$ are open sets in
[Cantor space](../spaces/cantor-set/index.md) for $n,m\in\mathbb N$.
For each $x\in T$ and each $n$ suppose $x\in G_{n,m}$ for all
sufficiently large $m$. Then there is a function
$g\colon\mathbb N\to\mathbb N$ such that for each $x\in T$ we have
$x\in G_{n,g(n)}$ for all sufficiently large $n$.

## Proof

If $\mathfrak t<\mathfrak b$, take any family of size $\mathfrak t$.
For each $x$ record the threshold for row $n$ as a function of $n$.
An [eventual upper bound](bounding-dominating-splitting-numbers.md)
for these functions suffices.

Otherwise $\mathfrak t=\mathfrak b$, since
[$\mathfrak t=\mathfrak p$](pseudo-intersection-number-eq-tower-number.md)
and [$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md).
Take an unbounded tower together with all finite subsets of
$\mathbb N$, coded by their characteristic functions. Use the
[interval selection argument](tower-gamma-example.md) on the rows as
given. At each step for row $n$ one needs only to choose an index
above a prescribed bound whose open set contains all subsets of a
finite initial interval. The hypothesis supplies such an index, since
there are only finitely many of those subsets. The argument then
gives eventual membership for every tower element and every finite
set. $\blacksquare$
