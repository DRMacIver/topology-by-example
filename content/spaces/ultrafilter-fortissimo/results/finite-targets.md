---
name: 'The second player cannot win the finite-choice game on $\omega$-covers using only the last two covers'
status: lean
lean: TopologyByExample.UltrafilterFortissimo.no_two_finite
order: 2
---
## Statement

In each inning the first player presents an
[$\omega$-cover](../../../properties/omega-menger.md) of the space and the second player
selects finitely many of its members. The second player wins if all the
selected sets together form an $\omega$-cover. There is no winning strategy
for the second player using only the number of the inning and the current
and previous covers.

## Proof

Since [all compact subsets are finite](../anticompact.md), this is
the [same game as on $k$-covers](two-covers.md). $\blacksquare$
