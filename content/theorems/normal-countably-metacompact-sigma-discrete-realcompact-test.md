---
name: 'Testing realcompactness on closed discrete subsets of a $\sigma$-discrete space'
kind: general
concerns:
  properties: [normal, t1, countably-metacompact, sigma-discrete, below-measurable, realcompact]
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.realcompact_of_closed_discrete
---
## Statement

Let $X$ be a [normal](../properties/normal.md)
[$T_1$](../properties/t1.md)
[countably metacompact](../properties/countably-metacompact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space.
Suppose every closed discrete subspace has cardinality
[below every measurable cardinal](../properties/below-measurable.md).
Then $X$ is [realcompact](../properties/realcompact.md).

## Proof

By the [ultrafilter criterion](real-ultrafilter-criterion.md)
for [completely regular](normal-r0-implies-completely-regular.md)
$T_1$ spaces, take an ultrafilter $p$ along which every continuous
real function has a finite limit. Consider the closed sets all of whose
open neighbourhoods belong to $p$. If finitely many of them had empty
intersection, normality would give them open neighbourhoods with empty
intersection, which is impossible for members of $p$. Hence some
ultrafilter $q$ contains all these closed sets.

This includes all closed members of $p$. Hence each continuous real
function has the same limit along $q$ as along $p$, by considering
closed neighbourhoods of its limit. In particular each countable
family of closed members of $q$ has nonempty intersection, by
[the countable open cover test](real-convergent-countably-metacompact-open-cover.md)
applied to the complements.

Every open $U\in q$ contains a closed member of $q$. Indeed, its
complement is closed and outside $q$, so some open set containing
that complement lies outside $p$. The complement of this open set
is a closed member of $p$ contained in $U$.

Write $X=\bigcup_n D_n$ for discrete $D_n$. Each $D_n$ is open in
its closure, since an open set isolating a point in $D_n$ also
isolates it in the closure by $T_1$. Thus if $D_n\notin q$, either
$\overline{D_n}\setminus D_n$ belongs to $q$ or the open complement of
$\overline{D_n}$ does. In either case a closed member of $q$ misses
$D_n$. By the intersection property this cannot hold for every $n$.

Take $D_n\in q$. Intersecting its closure with a closed member of
$q$ inside the open set $X\setminus(\overline{D_n}\setminus D_n)$
gives a closed discrete member $D$ of $q$. Every subset of $D$ is
closed in $X$, so the restriction of $q$ to $D$ is countably complete.
Indeed, if a countable intersection of members lay outside the
restriction, adjoining its complement would give a countable family
of closed members of $q$ with empty intersection. By hypothesis $q$
contains a singleton $\{x\}$. Then $p$ converges to $x$, since
no closed member of $p$ misses $x$. $\blacksquare$
