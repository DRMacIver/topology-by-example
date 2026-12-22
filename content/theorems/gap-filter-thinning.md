---
name: Thinning positive approximations in a filter
kind: general
status: lean
lean: TopologyByExample.GapFilter.thinning_iff
---
## Statement

Let $\mathcal F$ be a filter on $\mathbb N$ containing the cofinite sets.
Say that a sequence $(A_n)$ of members of $\mathcal F$ *approximates*
$B\in\mathcal F$ if each element of $B$ belongs to all sufficiently late
$A_n$. Say that $\mathcal F$ admits *thinning* if for every such
approximation there is a $C\in\mathcal F$ contained in infinitely
many $A_n$.

Thinning is equivalent to the conjunction of the following properties.

* Every sequence $(A_n)$ of members of $\mathcal F$ has a
  pseudointersection in $\mathcal F$, a member $D$ such that
  $D\setminus A_n$ is finite for every $n$.
* For every $h\colon\mathbb N\to\mathbb N$ some $E\in\mathcal F$
  misses $[n,h(n)]$ for arbitrarily large $n$.

## Proof

*From thinning.* Given $(A_n)$, the sets
$$
[0,n)\cup\bigcap_{j\leq n} A_j
$$
approximate $\mathbb N$. A member of the filter contained in
infinitely many of them is almost contained in every $A_j$.
The complements of $[n,h(n)]$ also approximate $\mathbb N$.
Thinning this sequence gives the second property.

*From pseudointersections and gaps.* Suppose $(A_n)$ approximates $B$.
Take a pseudointersection $D$ and choose $h(n)$ so that
$D\setminus[0,h(n)]\subseteq A_n$. For each $m$ pick $n(m)\geq m$
with $B\cap[0,m)\subseteq A_{n(m)}$. Choose $E$ missing
$[m,h(n(m))]$ for arbitrarily large $m$. For each such $m$,
$B\cap D\cap E\subseteq A_{n(m)}$, as seen by considering positions
below $m$ and above $h(n(m))$. $\blacksquare$
