---
name: Two consecutive covers suffice when a Menger strategy eventually forgets each cover
kind: general
status: lean
lean: TopologyByExample.CoverGames.two_iff_finite_visibility
concerns:
  properties: [2-markov-menger, strategically-menger, strategically-k-menger]
---
## Statement

For each inning $n$ prescribe a set $S(n)$ of indices, with
$n\in S(n)\subseteq\{0,\ldots,n\}$. A strategy on this schedule may
use $n$ and the covers at the prescribed indices. The schedule is fixed
before play. Say it *eventually forgets each cover* if each index
belongs to only finitely many $S(n)$.

A space is [2-Markov Menger](../properties/2-markov-menger.md) if and
only if the second player has a winning strategy in the
[Menger game](../properties/strategically-menger.md) on some schedule
which eventually forgets each cover.

The same equivalence holds for finite choices from
[$\omega$-covers](../properties/omega-menger.md) or
[$k$-covers](../properties/strategically-k-menger.md), with the
selected members required to form a cover of the same kind.

## Proof

*From two covers to eventual forgetting.* The schedule using the current
cover and its predecessor eventually forgets each cover.

*From eventual forgetting to two covers.* Let $S$ be a winning schedule
with this property. Put $b_0=0$ and choose $b_{j+1}>b_j$ so large that
no index below $b_j$ appears in any $S(n)$ for $n\ge b_{j+1}$.
Only finitely many appearances have to be passed at each step.

Repeat the $j$th incoming cover throughout the finite interval
$[b_j,b_{j+1})$. During this interval the original strategy can see
indices in the interval itself and, when $j>0$, the preceding interval.
It can therefore be simulated from the $j$th cover and its predecessor
alone. In inning $j$ take all the selections the simulation makes in
this interval. They form a finite subfamily of the current cover, and
the selected family over the whole play is unchanged.
$\blacksquare$
