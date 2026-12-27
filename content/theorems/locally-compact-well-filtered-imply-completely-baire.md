---
name: Locally compact well-filtered spaces are completely Baire
kind: implication
hypotheses: [locally-compact, well-filtered]
conclusion: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.of_locallyCompact_wellFiltered
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[well-filtered](../properties/well-filtered.md) space is
[completely Baire](../properties/completely-baire.md).

## Proof

Let $F$ be a closed subspace of $X$. Intersecting compact neighbourhoods
with $F$ gives a compact neighbourhood base at each point of $F$.
The space $X$ is [quasi-sober](locally-compact-well-filtered-implies-quasi-sober.md).
Every nonempty irreducible closed set in $F$ is also irreducible and
closed in $X$, so has a generic point. This point belongs to the set,
hence to $F$, and remains generic there. Thus $F$ is
[well-filtered](quasi-sober-implies-well-filtered.md), so
[Baire](locally-compact-well-filtered-implies-baire.md). $\blacksquare$
