---
name: A sharp bound for simultaneous thinning under $\mathfrak b<\mathfrak d$
kind: general
status: lean
lean: TopologyByExample.GapFilter.exists_sharp_thinning
---
## Statement

Assume the [bounding number](../axioms/bounding-number-aleph-one.md)
$\mathfrak b$ is strictly less than the
[dominating number](../axioms/dominating-number-aleph-one.md) $\mathfrak d$.
There is a proper filter $\mathcal F$ on $\mathbb N$ containing the
cofinite sets, with [prescribed gaps and finite selections](gap-filter-finite-selections.md)
and [thinning](gap-filter-thinning.md), for which the following
property holds exactly when $|I|<\mathfrak b$.

For every $B\in\mathcal F$ and every family $(A_{i,n})_{i\in I,n\in\mathbb N}$
of members of $\mathcal F$ such that each sequence $(A_{i,n})_n$
approximates $B$, there are a single $C\in\mathcal F$ and a strictly
increasing $j\colon\mathbb N\to\mathbb N$ such that for each $i\in I$,
$$
C\subseteq A_{i,j(m)}\quad\text{for all sufficiently large }m.
$$
The starting time may depend on $i$.

## Proof

*Below $\mathfrak b$.* Use the
[filter constructed from a scale](gap-filter-finite-selections.md)
in the case $\mathfrak b<\mathfrak d$. Its basic sets $B_\alpha$,
$\alpha<\mathfrak b$, decrease modulo finite sets. Every family of
fewer than $\mathfrak b$ members has a pseudointersection in the filter.
Indeed, choose a basic set almost contained in each member. Their
indices are bounded by [regularity](bounding-number-regular.md),
so any later basic set works. Together with gaps this gives thinning.

Take a pseudointersection $D$ for the whole family $(A_{i,n})$.
For each $i,m$ choose $t_i(m)$ so that for $n\geq t_i(m)$ both
$$
B\cap[0,m)\subseteq A_{i,n}
\qquad\text{and}\qquad
n\in D\ \Longrightarrow\ n\in A_{i,m}
$$
hold. Choose a strictly increasing $g$ eventually dominating every
$t_i$. By the gap property take $E\in\mathcal F$ missing
$[r,g(g(r))]$ for infinitely many $r$. Enumerate those $r$ in
increasing order as $r_m$ and put $j(m)=g(r_m)$.

Set $C=B\cap D\cap E$. Fix $i$. For all sufficiently large $m$,
both $t_i(r_m)\leq g(r_m)$ and $t_i(g(r_m))\leq g(g(r_m))$ hold.
The first inequality puts the elements of $C$ below $r_m$ in
$A_{i,j(m)}$. The second does the same above $g(g(r_m))$, and the
gap leaves no other elements to consider.

*At or above $\mathfrak b$.* This direction holds for every proper
filter containing the cofinite sets. On $\mathfrak b$ indices take
an [unbounded family of increasing functions](bounding-scales.md)
$f_i$. Put $A_{i,n}=\mathbb N\setminus[n,f_i(n)]$ there and
$A_{i,n}=\mathbb N$ on all remaining indices. Each sequence
approximates $\mathbb N$. If $C,j$ worked, let $v(m)$ be the first
member of $C$ at least $j(m)$. Such a member exists since $C$ is
infinite. For each chosen $i$ we would eventually have
$$
f_i(m)\leq f_i(j(m))<v(m),
$$
contradicting unboundedness. $\blacksquare$
