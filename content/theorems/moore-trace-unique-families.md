---
name: 'Quasi-developments with unique members and small levels'
kind: general
status: lean
lean: TopologyByExample.MooreTraces.QuasiDevelopable.small
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.9, p. 155'
    note: 'The source gives the unique-member formulation. The cardinal bound follows here by retaining sets with private points.'
---
## Statement

Suppose $X$ has a base of size at most an infinite cardinal
$\kappa$ and is quasi-developable. Thus there are open families
$\mathcal G_n$ whose nonempty stars at each point form a
neighbourhood base. Then there are open families $\mathcal D_n$
with $\left|\bigcup_n\mathcal D_n\right|\le\kappa$
such that for every $x\in U$ open some $\mathcal D_n$
has exactly one member containing $x$, and that member lies in $U$.

## Proof

Well order the open sets. For each pair $n,m$, group the members
of $\mathcal G_m$ by their first containing member of $\mathcal G_n$,
ignoring those with no such member. Take the union within each group.

For $x\in U$ choose $n$ with a nonempty star at $x$ inside $U$.
Let $V$ be the first member of $\mathcal G_n$ containing $x$.
Choose $m$ with a nonempty star at $x$ inside $V$.
Each member of $\mathcal G_m$ containing $x$ has first parent
$V$, since any earlier parent would also contain $x$.
Exactly one group union contains $x$, and it lies inside
$V\subseteq U$.

At each level keep only sets having a point in no other
member of the level. This preserves the witnesses just obtained.
For each retained set choose such a point and a member of the
given small base containing it inside the set.
Different retained sets get different basic sets.
There are countably many levels. $\blacksquare$
