---
name: 'Convergence on the two grids of binary words'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, countable, t2, frechet-urysohn, almost-discrete]
  spaces: [finite-support-grid, height-bound-grid]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.tests_iff
---
## Statement

Let $D$ consist of pairs $(p,m)$ where $p$ is a finite binary word
and $m\in\mathbb N$. Write $|p|$ for its length, and
$$
 C(z,k)=\{(p,m): |p|\ge k,\ p\restriction k=z\restriction k\}
$$
for the cone of depth $k$ at an infinite binary sequence $z$.
Let $R$ consist of the sequences with only finitely many ones.
Take any family $(f_i)_{i<\mathfrak b}$ of functions $\mathbb N\to\mathbb N$,
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).
Let $b_i$ be the characteristic function of the range
of $f_i$. Put $L=\{b_i:i<\mathfrak b\}$.

Consider two conditions on sets $A\subseteq D$.

* In the first test, $A$ misses some cone at each $z\in R$.
* In the second test, $A$ misses some cone at each $z\notin R\cup L$.
  Also, for each $i$ there is $k$ such that
  $m\le f_i(|p|)$ for all $(p,m)\in A\cap C(b_i,k)$.

For either test let $o$ be the empty word at height zero. Declare
$U$ open if it misses $o$ or almost contains every set passing the
test, where *almost* allows finitely many exceptions. In each space
the subsets converging to $o$ are exactly those passing its test.
Here a set converges to $o$ when each neighbourhood of $o$ almost
contains it.

## Proof

Finite unions of finite sets are finite, so the specified open
sets are closed under finite intersections. A union containing $o$
has a member containing $o$, which gives the rule for unions.
Convergence of a set passing the test follows from the definition.

For the converse, each requirement says that $A$ must miss some
member of a decreasing sequence $H_k$ with empty intersection.
For avoidance take $H_k=C(z,k)$. For a height restriction take the
portion of $C(b_i,k)$ above the bound. Suppose $A$ converges yet
meets each $H_k$. Choose $a_k\in A\cap H_k$. The range $B$ is
infinite since every finite set misses some $H_k$. Every set
passing the test meets $B$ only finitely. Thus $(D\setminus B)\cup\{o\}$
is an open neighbourhood of $o$ omitting infinitely many points of
$A$, a contradiction. $\blacksquare$

## The scale used in the grids

In the [grid with height bounds](../spaces/height-bound-grid/index.md)
take a [$\mathfrak b$-scale](bounding-scales.md) with $f_i(0)>0$.
Adding one to each value of every term of a scale gives positivity
while preserving unboundedness and all eventual inequalities.
Each function is strictly increasing and determined by its range.
Strict eventual growth along the scale therefore makes the codes
distinct. They all have infinite support.
