---
property: omega-resolvable
value: true
when: [second-countable, large-open-sets]
status: lean
lean: TopologyByExample.CountableDeletion.omegaResolvable
---
Take a countable base $\mathcal B$ of nonempty open sets of $X$.
Choose distinct points $x(B,n,\alpha)\in B$ for all $B\in\mathcal B$,
$n\in\mathbb N$ and $\alpha<\omega_1$. To do this, work in order of
$\alpha$. At each stage only countably many points have been used,
and there are countably many pairs $(B,n)$ to handle in turn. Each
$B$ is uncountable, so a fresh point is always available.

For each $n$, collect all the points $x(B,n,\alpha)$ into a set $D_n$.
The sets $D_n$ are pairwise disjoint and each meets every $B\in\mathcal B$
in uncountably many points. Every nonempty open set of $X'$ contains
some $B$ with at most countably many points removed, so all the
$D_n$ are dense in $X'$. $\blacksquare$
