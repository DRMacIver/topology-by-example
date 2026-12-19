---
name: Winning strategies on uncountable Fortissimo powers must revisit some cover infinitely often
kind: general
status: lean
lean: TopologyByExample.Fortissimo.power_reuses
concerns:
  properties: [2-markov-menger, strategically-menger, strategically-k-menger]
---
## Statement

Adjoin to an uncountable discrete set $A$ a point whose open
neighbourhoods are exactly the sets containing it with countable
complement. Let $X$ be any power of this space with at least two
coordinates. On any [prescribed schedule](menger-eventual-forgetting.md)
giving the second player a win in the
[Menger game](../properties/strategically-menger.md) on $X$, there is
some index $i$ visible at infinitely many innings. The same holds
for the finite-choice games on
[$\omega$-covers](../properties/omega-menger.md) and
[$k$-covers](../properties/strategically-k-menger.md).

## Proof

If every index disappeared eventually, the
[block argument](menger-eventual-forgetting.md) would give a win
using only the inning number and the last two covers.

A win with this restriction on $\omega$- or $k$-covers gives a Menger
win with the same restriction. Replace any ordinary cover without a
finite subcover by all its finite unions. These are proper open sets
and cover every compact target by a single member. Expand the
strategy's selected unions into their finitely many constituents,
fixing all representations in advance. On innings with a finite
subcover, play that subcover and use a fixed legal family in the
simulation. Such a family is available from any cover without a
finite subcover. If all covers have finite subcovers, choosing them
directly suffices.

Identify a subset of $A$ with $\omega_1$ and collapse all remaining
points to the distinguished point. The resulting surjection onto
the [Fortissimo space of size $\aleph_1$](../spaces/fortissimo-aleph-one/index.md)
is continuous since the inverse image of a neighbourhood of the
distinguished point has countable complement. Projecting to two
coordinates and applying this surjection to each maps $X$ continuously
onto the Fortissimo square. A 2-Markov Menger win passes to a
continuous image by pulling back each cover and returning the
original members corresponding to the selections. This contradicts
the [square obstruction](../spaces/fortissimo-square/2-markov-menger.md).
$\blacksquare$
