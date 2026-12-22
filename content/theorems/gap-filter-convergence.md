---
name: Monochromatic label approximations that miss a neighbourhood
kind: general
status: lean
lean: TopologyByExample.GapFilter.exists_missed_approximations
concerns:
  properties: [k-menger, compact]
---
## Statement

Let $X$ be [$k$-Menger](../properties/k-menger.md). Suppose that the
labels $B_x\subseteq\mathbb N$ for $x\in X$ form a base of a proper
filter $\mathcal F$ containing the cofinite sets and admitting
[thinning](gap-filter-thinning.md). Suppose every coordinate test
$\{x:i\in B_x\}$ is open.

Colour $X$ with fewer than $\mathfrak b$ colours, where $\mathfrak b$
is the [bounding number](../axioms/bounding-number-aleph-one.md).
There are a point $x$, an open neighbourhood $U$ of $x$ and an
injective sequence $(y_m)$ outside $U$, all of whose terms have
the colour of $x$, such that

* the labels $B_{y_m}$ approximate $B_x$, and
* some label $B_z$ is contained in $B_x$ and in every $B_{y_m}$.

Moreover, given fewer than $\mathfrak b$ [compact](../properties/compact.md)
sets and a function $g\colon\mathbb N\to\mathbb N$, we can take $x$
and every $y_m$ in the set $S$ of points outside all these compact
sets whose labels miss $[n,g(n)]$ for arbitrarily large $n$.

## Proof

*Avoiding compact sets.* Every label is infinite. Given a compact
set $K$ and $n$, the coordinate tests at $i\geq n$ cover $K$.
A finite subcover gives $f_K(n)\geq n$ such that every label on $K$
meets $[n,f_K(n)]$. For any family of fewer than $\mathfrak b$ compact
sets choose a common eventual bound $f$ for these functions.
By [the gap criterion for thinning](gap-filter-thinning.md), some
member of $\mathcal F$ misses $[n,\max(f(n),g(n))]$ for arbitrarily
large $n$. Any label inside this member witnesses the prescribed
gaps at a point outside the whole family.

*Choosing the endpoint.* For each colour $c$ and finite
$t\subseteq\mathbb N$ put
$$
A(c,t)=\{y\in S:y\text{ has colour }c,\ t\subseteq B_y\}.
$$
Whenever $A(c,t)$ lies in a compact set, add one such compact set
to the given family. There are still fewer than $\mathfrak b$ compact
sets, since each colour contributes at most countably many. Choose
$x\in S$ outside this enlarged family as above. Write $c$ for its
colour. No set $D_n=A(c,B_x\cap[0,n))$ lies in a compact set,
since each contains $x$.

*Choosing the sequence.* By the
[finite selection lemma](k-menger-finite-selections-compact-bound.md)
choose finite sets $E_n\subseteq D_n$ whose union $T$ lies in no
compact set. Some open neighbourhood $U$ of $x$ misses infinitely
many points of $T$. Otherwise $T\cup\{x\}$ would be compact, since
one member of any open cover would leave only finitely many points
uncovered.

Take an injective sequence in $T\setminus U$. For each $n$ it
eventually avoids the first $n$ finite blocks, so its labels
approximate $B_x$. Thin to a subsequence whose labels contain a
common member $C$ of $\mathcal F$. Take $B_z\subseteq C\cap B_x$.
$\blacksquare$
