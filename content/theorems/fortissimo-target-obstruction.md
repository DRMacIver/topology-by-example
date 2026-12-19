---
name: A Fortissimo space needs earlier covers for finite and compact targets
kind: general
status: lean
lean: TopologyByExample.Fortissimo.reuses_for_targets
concerns:
  properties: [2-markov-menger, omega-menger, strategically-k-menger]
---
## Statement

Let $X$ be a [Fortissimo space](../families/fortissimo-spaces/index.md)
on an uncountable set. In each inning the first player presents an
[$\omega$-cover](../properties/omega-menger.md), or in the compact
version a [$k$-cover](../properties/strategically-k-menger.md). The
second player selects finitely many members, aiming for the selected
members to form a cover of the same kind.

In both games a [prescribed schedule](menger-eventual-forgetting.md)
giving the second player a win must allow access to some individual
cover at infinitely many innings.

## Proof

A winning strategy on $X$ transfers to $X^2$ with
[the same schedule](cover-games-finite-powers.md). The
[obstruction on powers with at least two factors](fortissimo-power-obstruction.md)
then applies.
$\blacksquare$
