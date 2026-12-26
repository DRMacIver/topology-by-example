---
name: A σ-compact metrizable Rothberger space is countable
kind: implication
hypotheses: [metrizable, sigma-compact, rothberger]
conclusion: countable
status: lean
lean: TopologyByExample.CoverGames.Wins.countable_of_sigmaCompact_metrizable
---
## Statement

Every [metrizable](../properties/metrizable.md) [σ-compact](../properties/sigma-compact.md)
[Rothberger](../properties/rothberger.md) space is [countable](../properties/countable.md).

## Proof

Cover the space by countably many compact subspaces. Each is closed,
hence Rothberger. Indeed, extend every member of a relative open cover
to an open set containing the complement of the subspace and then
restrict the selections to the subspace.

Each compact piece is therefore
[scattered](compact-t2-rothberger-implies-scattered.md), hence
[functionally countable](sigma-compact-scattered-implies-functionally-countable.md).
Since it is metrizable it is
[countable](functionally-countable-submetrizable-implies-countable.md).
A countable union finishes the proof. $\blacksquare$
