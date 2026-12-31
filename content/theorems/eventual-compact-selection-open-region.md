---
name: Relatively compact open sets from eventual selections
kind: general
concerns:
  properties: [countable-pi-character, k1-space, pseudoradial, k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.open_region
---
## Statement

Suppose $X$ has [countable $\pi$-character](../properties/countable-pi-character.md)
and is a [$k_1$-space](../properties/k1-space.md) or
[pseudoradial](../properties/pseudoradial.md).
A *$k$-cover* of $X$ is a family of proper open subsets such that every
compact subset of $X$ lies in a member of the family.
Suppose that for every sequence of $k$-covers one can select finitely
many members at each round so that every compact subset lies in a
selected member at every sufficiently late round.

Every nonempty open set $O$ then contains a nonempty open set $V$
such that every open cover of $X$ has a finite subfamily covering $V$.

## Proof

At a point $p\in O$ list a countable local $\pi$-base $(B_n)$ of
sets contained in $O$, repeating each member infinitely often.
If no $B_n$ works, choose for each $n$ an open cover of $X$ no finite
part of which covers $B_n$. The finite unions from that cover form
a $k$-cover. Make the indicated finite selections from these $k$-covers.
Some $x_n\in B_n$ is missed by all selections at round $n$.

Every compact subset therefore contains only finitely many terms
of $(x_n)$. As in the [open set argument](open-relative-region-pi-character.md),
this prevents $p$ being a cluster point. Indeed each compact set has
compact saturation, so meets only finitely many of the closures of
the individual terms. A union of a tail of these closures is closed
by the $k_1$ or pseudoradial test in that argument. A sufficiently
late such union misses $p$. This contradicts the choice of the $B_n$,
which ensures that every neighbourhood of $p$ contains infinitely
many terms. $\blacksquare$
