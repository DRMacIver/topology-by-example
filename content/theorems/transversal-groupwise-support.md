---
name: 'Finitely many almost disjoint sets supporting all rows of a full transversal test'
kind: general
concerns:
  properties: [full-transversal-dichotomy, countably-infinite]
status: lean
lean: TopologyByExample.Alpha.Transversal.Reduction.Branches.finite_support
---
## Statement

For each $i\in I$ let $B_i$ be the range of an injection of
$\mathbb N$ into the positive integers. Assume $B_i\cap B_j$
is finite whenever $i\ne j$. Suppose
$|I|<\mathfrak b$, the [bounding number](bounding-dominating-splitting-numbers.md).
Let $\mathcal P$ be any family of subsets of $\mathbb N$ such
that each member lies in some $B_i$.

Isolate every positive integer. Declare a set containing $0$ open
if it contains all but finitely many points of each member of
$\mathcal P$. Let $(S_n)$ be countably infinite rows converging
to $0$ in this topology, with overlaps allowed. Suppose that for
every [thinning](transversal-overlap.md) a set converging to $0$
meets every thinned row.

Then there is a finite $F\subseteq I$ such that
$$
 S_n\setminus\bigcup_{i\in F} B_i
 \quad\text{is finite for every }n.
$$

## Proof

The rule defines a topology since finite intersections combine
finitely many exceptional sets for each member of $\mathcal P$,
and a union containing $0$ has a member containing $0$.

*Finding the finite family.* Let $F$ consist of the $i$ such that
some row meets $B_i$ infinitely. Suppose $F$ is infinite. Choose
distinct $i_k\in F$ and indices $r(k)$ such that
$$
 D_k=S_{r(k)}\cap B_{i_k}
$$
is infinite. The same row might be chosen several times.

For each $i\in I$ choose $f_i(k)$ bounding the finite set
$D_k\cap B_i$ when $i\ne i_k$. Put $f_i(k)=0$ when $i=i_k$.
By the bound on $|I|$ there is a function $g$ eventually dominating
each $f_i$. Put
$$
 T_k=\{m\in D_k\mid m>\max\{k,g(k)\}\}.
$$
Every $T_k$ is infinite. Each $B_i$ misses every sufficiently late
$T_k$, since $i=i_k$ occurs at most once.

*Why the thinning is impossible.* Every set $A$ converging to $0$
also misses every sufficiently late $T_k$. Otherwise choose one
point of $A\cap T_k$ for infinitely many $k$. Their set is infinite
since the chosen points exceed $k$. It omits $0$ and meets every
$B_i$ finitely, so its complement is an open neighbourhood of $0$.
This contradicts convergence of $A$.

Apply this fact to each of the first $m$ rows. Eventually none
meets $T_k$, so $r(k)\ge m$ eventually. Pass to a subsequence
along which $r(k)$ is strictly increasing. Thin these distinct
rows to their $T_k$ and leave all other rows unchanged. A set
converging to $0$ and meeting every thinned row now contradicts
the same fact. Thus $F$ is finite.

*Covering the rows.* For each $n$, the part of $S_n$ outside
$\bigcup_{i\in F} B_i$ meets every $B_i$ finitely. Remove $0$
from this part. Its complement is an open neighbourhood of $0$,
so convergence of $S_n$ makes the part finite. $\blacksquare$
