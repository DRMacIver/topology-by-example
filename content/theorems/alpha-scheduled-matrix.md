---
name: 'A P-point and a family of tests for three nested ideals'
kind: general
status: lean
lean: TopologyByExample.Alpha.Triple.Scheduled.construct
---
## Statement

Let $B\subseteq H\subseteq T$ be [ideals](transversal-single-ideal.md)
on $\mathbb N$ containing the finite sets.
Use the [allowed sets and the requirements $Q_T$](alpha-scheduled-selections.md)
on $D=\mathbb N^2$ with $R_i=\{i\}\times\mathbb N$.

If $B$ is proper and the [row bounds hypothesis](alpha-scheduled-bounds.md)
holds, there are a free P-point ultrafilter $p$ on $\mathbb N$ and a
family $\mathcal J$ of subsets of $D$ such that, writing
$K=\mathcal J^\perp$ for its [orthogonal](transversal-single-ideal.md),
all the following hold.

* Every $R_i$ belongs to $K$ and every member of $K$ is allowed
  for $p,B,H,T$.
* If $s_n\in K$ for all $n$ and $\bigcup_n s_n$ is allowed,
  some $C\in K$ contains all but finitely many points of each
  $s_n$.
* If all $s_n$ are infinite members of $K$, there is an $A\in K$
  satisfying $Q_T(s,A)$.

## Proof

We first construct $p$, using
[$\mathfrak d=\mathfrak c$](alpha-scheduled-cardinals.md).
Then we choose $\mathcal J$ for that $p$.

*Building the filter.* List all functions $u:\mathbb N\to\mathbb N$
in order type the least ordinal of cardinality $\mathfrak c$.
Start a [filter base](../glossary/filter-and-ultrafilter.md)
with all cofinite sets. At each step we adjoin one set and close
under finite intersections, keeping every member infinite.
Take unions at limits. At a stage $\xi$ the current base
$\mathcal F$ has size at most $\max(\aleph_0,|\xi|)<\mathfrak c$.

If some fibre of the current $u$ meets each $F\in\mathcal F$
infinitely, adjoin that fibre. Otherwise every $F\in\mathcal F$
meets infinitely many fibres. Indeed, for each fibre there is
a base member meeting it finitely. If finitely many fibres covered
$F$, intersecting $F$ with the corresponding base members would
give a finite member of $\mathcal F$.

In this second case define
$$
 f_F(n)=\min\{k\in F\mid u(k)>n\}.
$$
The family of these functions has size below the
[dominating number](bounding-dominating-splitting-numbers.md).
Choose $h:\mathbb N\to\mathbb N$ with $h(n)>f_F(n)$ for infinitely
many $n$ for each $F$. Adjoin
$$
 W=\bigcup_n\{k\le h(n)\mid u(k)>n\}.
$$
Each $F$ meets $W$ infinitely, since $u(f_F(n))>n$ at the
indicated indices. Each fibre $u^{-1}(\{i\})$ meets $W$ finitely
since only $n<i$ can contribute. Both choices of the new set
therefore preserve infinitude of all finite intersections.

*The P-point property.* The final base generates a free
ultrafilter $p$. Every two-valued function had to give a fibre
at its step, so every set or its complement belongs to $p$.
For any countable partition with no part in $p$, the function
giving the part of each integer supplied a member of $p$ meeting
every part finitely.

Given $U_n\in p$, take the partition into $\bigcap_n U_n$ and
the sets of points first omitted at each $n$. If the intersection
is in $p$, it works as a pseudo-intersection. Otherwise no part
belongs to $p$. Take a member of $p$ meeting each part finitely.
Its difference from $U_n$ lies in the parts first omitted at
stages up to $n$, hence is finite.

*Choosing the tests.* The [selection lemma](alpha-scheduled-selections.md)
applies to this $p$. The allowed ideal and $Q_T$ therefore satisfy
the hypotheses of the [construction by generators](alpha-scheduled-generators.md).
Its one family of tests gives all three assertions.
$\blacksquare$
