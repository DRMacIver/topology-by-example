---
name: Every locally second countable locally compact quasi-sober space is convergently strongly Choquet
kind: implication
hypotheses: [locally-second-countable, locally-compact, quasi-sober]
conclusion: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_locallyCompact
---
## Statement

Every [locally second countable](../properties/locally-second-countable.md) [locally compact](../properties/locally-compact.md) [quasi-sober](../properties/quasi-sober.md) space is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

Take an open cover by second countable subspaces. Local compactness passes to them by shrinking neighbourhoods. Quasi-sobriety also passes to open subspaces, since the ambient closure of an irreducible closed subset of an open piece has a generic point, which must belong to the piece.

The Kolmogorov quotient of each piece is [locally compact](kolmogorov-quotient-locally-compact.md), [second countable](kolmogorov-quotient-second-countable.md) and [quasi-sober](kolmogorov-quotient-quasi-sober.md). Being $T_0$, it is sober, so it is [quasi-Polish](second-countable-locally-compact-sober-implies-quasi-polish.md). Thus each piece admits a [convergent strategy](kolmogorov-quotient-quasi-polish.md). At the first move choose a piece containing the mark and restrict the game to it. Neighbourhoods there are neighbourhoods in the whole space. $\blacksquare$
