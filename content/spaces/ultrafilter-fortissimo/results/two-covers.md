---
name: The last two covers do not suffice for compact targets
status: lean
lean: TopologyByExample.UltrafilterFortissimo.no_two_compact
order: 1
---
## Statement

In the finite-choice game on $k$-covers there is no winning
strategy for the second player using only the inning and the
current and previous covers.

## Proof

A win would restrict to the closed Fortissimo subspace.
Indeed, extend each open set in a cover by the entire complement
of this subspace. A compact target meets the closed subspace in
a compact set. Taking traces of the replies therefore gives a
strategy with the same information.

The [finite power theorem](../../../theorems/cover-games-finite-powers.md)
would give the same strategy on the Fortissimo square, contradicting
the [need to revisit some cover infinitely often](../../../theorems/fortissimo-power-obstruction.md). $\blacksquare$
