---
name: 'The second player cannot win the finite-choice game on $k$-covers using only the last two covers'
status: lean
lean: TopologyByExample.UltrafilterFortissimo.no_two_compact
order: 1
---
## Statement

In each inning the first player presents a
[$k$-cover](../../../properties/strategically-k-menger.md) of the space and
the second player selects finitely many of its members. The second player
wins if all the selected sets together form a $k$-cover. There is no
winning strategy for the second player using only the number of the inning
and the current and previous covers.

## Proof

A winning strategy of this kind would give one on the closed Fortissimo
subspace $F$. Indeed, extend each open set of $F$ in a $k$-cover of $F$ by the entire
complement $\mathbb N$. A compact target meets the closed subspace in
a compact set. Taking traces of the replies therefore gives a
strategy with the same information.

The [finite power theorem](../../../theorems/cover-games-finite-powers.md)
would then give such a strategy on the square of $F$, contradicting
the [need to revisit some cover infinitely often](../../../theorems/fortissimo-power-obstruction.md). $\blacksquare$
