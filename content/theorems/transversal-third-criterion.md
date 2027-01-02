---
name: 'The full transversal dichotomy detects a P-point on the column labels'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Transversal.Third.fullAt_iff
---
## Statement

Let $q$ be an [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ and let $J=\{L\subseteq\mathbb N:L\notin q\}$.
On $D=\mathbb N^2$ write $o=(0,0)$, $\pi(i,j)=i$ and
$R_i=\{i\}\times\mathbb N$.

Suppose a [matrix space](../families/power-alpha-matrices/index.md)
on $D$ satisfies the [three bounds and selection conditions](alpha-triple-timing.md)
with $B=H=T=J$. In detail, $J$ contains all finite sets, and the
bounding ideal consists of the [allowed sets](alpha-triple-construction.md)
for these bounds and an auxiliary free
[$P$-point](../glossary/p-point.md) ultrafilter $p$.
The space has [$\alpha_4$](../properties/alpha-4.md), and the
following hold at $o$.

* If the union of a [converging array](alpha-triple-tails.md)
  is allowed, some set converging to $o$ contains almost all of
  each row.
* For each $L\in J$, one set converging to $o$ meets $R_i$ for
  every $i\in L$.

Then the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $o$ if and only if $q$ is a $P$-point.

## Proof

Call a set of labels *small* if it belongs to $J$.
The three bounds reduce to one condition on $A\subseteq D$,
namely $\pi[A]\in J$. Indeed, this is the last bound and both
other sets of labels are subsets of $\pi[A]$. In particular,
every set converging to $o$ has small projection.

For any small $K$ and any converging rows $S_n$, one set
converging to $o$ contains almost all of each $S_n\cap\pi^{-1}[K]$.
Indeed, as in the [approximation by a converging set](alpha-triple-construction.md),
use the rows $R_0\cup(S_n\cap\pi^{-1}[K])$. They are infinite
and converge to $o$ since $R_0$ does. Their union projects into
the small set $K\cup\{0\}$, so cofinite amalgamation applies.

*The $P$-point property gives the dichotomy.* Suppose $q$ is a
$P$-point. Take disjoint converging rows $S_n$ for which every
thinning has a converging full transversal. Let $R$ consist of
the labels $i$ for which $R_i$ meets infinitely many $S_n$ in
infinite sets.

If $R$ is finite it is small. If $R$ is infinite, enumerate its
labels and apply [simultaneous selection](transversal-simultaneous.md)
to the corresponding $R_i$. It gives one converging set meeting
them all. Thus $R$ lies in its small projection.

Each $\pi[S_n]$ is small, so the
[$P$-point bound on the columns](transversal-third-subfamily.md)
gives a small $K$ with $S_n\setminus\pi^{-1}[K]$ finite for
infinitely many $n$. Approximation now yields one converging set
containing almost all of each of those rows.

*The dichotomy gives the $P$-point property.* Suppose the
dichotomy holds at $o$. As every finite set is small, $q$ is free.
By taking complements, it suffices to show that for any sequence
$I_n\in J$ some $L\in J$ has $I_n\setminus L$ finite for every $n$.

Choose an infinite $M\in J$ by splitting $\mathbb N$ into two
infinite sets and taking one outside $q$. Put
$$
 W_n=M\cup\bigcup_{j\le n}I_j.
$$
These are increasing infinite members of $J$. Take
[disjoint converging graphs](transversal-third-graphs.md) $S_n$
projecting bijectively onto $W_n$.

For any thinning $V_n\subseteq S_n$ the projections $\pi[V_n]$
are infinite. A single small $K$ meets each projection infinitely.
Indeed, visit each projection infinitely often, choosing two fresh
points in it at each visit. The sets of first and second choices
are disjoint, so one is small. For this $K$, every
$V_n\cap\pi^{-1}[K]$ is infinite. Applying approximation to the
rows $V_n$ gives a converging set meeting them all, from which
one can choose a full transversal.

By the dichotomy some $A$ converging to $o$ has $S_n\setminus A$
finite for infinitely many $n$. Put $L=\pi[A]\in J$. For those
$n$ we have
$$
 W_n\setminus L\subseteq\pi[S_n\setminus A].
$$
For any $j$ there is such an $n\ge j$, so $I_j\setminus L$
is finite. $\blacksquare$
