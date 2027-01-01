---
name: 'A maximal almost disjoint family with the thinning property when $\mathfrak d=\mathfrak c$'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.DominatingMad.exists_mad
---
## Statement

Assume the [dominating number](bounding-dominating-splitting-numbers.md)
$\mathfrak d$ equals the continuum $\mathfrak c$.

There is a [maximal almost disjoint family](../glossary/almost-disjoint-family-and-tower.md)
$\mathcal F$ of infinite subsets of $\mathbb N^2$, containing every
column $\{i\}\times\mathbb N$, with the following property. Given distinct
$B_n\in\mathcal F$ and infinite $S_n\subseteq B_n$, there are
infinite $T_n\subseteq S_n$ such that every finite union of members
of $\mathcal F$ misses some $T_n$.

## Proof

Start with the vertical columns. During a recursion of length
$\mathfrak c$ we add almost disjoint sets and record sequences
of pairwise disjoint infinite sets $T_n$. Record a sequence only
when each $T_n$ lies in a member already present. Maintain the
stronger condition that every finite union of members misses
**infinitely** many $T_n$ in each recorded sequence.

Schedule every infinite $Y\subseteq\mathbb N^2$ and every sequence
$(S_n)$ of infinite subsets cofinally often. There are $\mathfrak c$
requests, so we can arrange this by repeating each $\mathfrak c$
times. At any stage the family and the list of records both have
size below $\mathfrak d$.

* For a sequence, act when $S_n\subseteq B_n$ for some distinct
  current members $B_n$. Each current member then meets all but
  finitely many $S_n$ in finite sets. Use the
  [disjoint thinning lemma](transversal-dominating-thin.md)
  to obtain and record $T_n$.
* For $Y$, act when it meets every current member in a finite set.
  Then it also meets every recorded $T_n$ in a finite set. For each
  record and each finite subfamily take the infinite set $J$ of
  indices missed by its union. There are fewer than $\mathfrak d$
  such pairs. By the [simultaneous avoidance lemma](transversal-dominating-avoid.md),
  some infinite $Z\subseteq Y$ still misses infinitely many $T_n$
  with $n\in J$ for every pair. Adjoin $Z$. This preserves the
  condition even for unions that use $Z$.

At a limit stage every finite subfamily is already present at an
earlier stage. The requests for $Y$ give maximality. For the final
thinning property, a countable sequence of chosen members $B_n$
is present by some stage since $\mathfrak c$ has uncountable
cofinality. Take a later request for $(S_n)$. The recorded sequence
works in the final family. $\blacksquare$
