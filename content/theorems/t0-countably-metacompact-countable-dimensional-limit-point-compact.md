---
name: Countable compactness from countable dimension and limit point compactness
kind: implication
hypotheses: [t0, countably-metacompact, countable-dimensional, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompact_of_limitPointCompact_countablyMetacompact_countableDimensional
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md)
[$T_0$](../properties/t0.md)
[countably metacompact](../properties/countably-metacompact.md) space
of [countable dimension](../properties/countable-dimensional.md)
is [countably compact](../properties/countably-compact.md).

## Proof

Each point [specialises to a closed point](t0-countably-metacompact-countable-dimensional-closed-point.md),
so every nonempty closed set contains a closed point. If a countable
open cover $(U_n)$ had no finite subcover, choose a closed point $x_n$
outside $\bigcup_{i\le n}U_i$. Each cover member meets only finitely many
terms, so the range is infinite. At any point take a cover member
containing it and remove the finitely many other points of the range
in that member. This gives an open neighbourhood witnessing failure
of accumulation, contrary to limit point compactness. $\blacksquare$
