---
name: 'Adding a character for countably many tests'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.prevent_all
order: 2
---
## Statement

Let $\mathcal A$ be a countable family of sets in $K$ on each of
which every [mask](../index.md) vanishes with only finitely many
exceptions. Let $T_k$ be a sequence of sets, none
[controlled by $\mathcal A$](masks.md). There is a character $d$
vanishing cofinitely on every member of $\mathcal A$ and nonzero at
infinitely many points of each $T_k$.

## Proof

Exhaust $\mathcal A$ by increasing finite subfamilies with unions
$H_n$. Start with the zero mask $d_0$ and no marked points. Schedule
each $k$ infinitely often.

At step $n$, for the current $k$, choose a mask vanishing on $H_n$
and on all marked points but nonzero at some $v_n\in T_k$. Such a
mask exists since $T_k$ is uncontrolled. If $d_n(v_n)=0$, subtract
this mask from $d_n$ to form $d_{n+1}$. Otherwise keep $d_n$.
Mark $v_n$. Each step marks a new point and permanently fixes its
value at one.

Take the pointwise limit of $d_n$ along a free
[ultrafilter](../../../glossary/filter-and-ultrafilter.md) on $\mathbb N$.
Each value is the unique one taken on a set of indices belonging to
the ultrafilter. Intersecting three such sets shows that the result
$d$ is additive. On each $H_n$ it agrees with $d_n$, since later
steps leave all these values unchanged. Thus $d$ vanishes cofinitely
on every member of $\mathcal A$. The marked points witness the
required nonvanishing on every $T_k$. $\blacksquare$
