---
name: Spaces with unique sequential limits and $G_\delta$ points are well-filtered
kind: implication
hypotheses: [unique-sequential-limits, gdelta-points]
conclusion: well-filtered
status: lean
lean: TopologyByExample.UniqueLimits.wellFiltered_of_gdelta
---
## Statement

Every space with [unique sequential limits](../properties/unique-sequential-limits.md)
and [$G_\delta$ points](../properties/gdelta-points.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

Let $F$ be a subspace containing two distinct points $x,y$.
Write $\{x\}$ as a countable intersection of open sets and take their
traces on $F$. Each trace contains $x$. Add the set $F\setminus\{x\}$,
which contains $y$ and is open in $F$ since
[$X$ is $T_1$](unique-sequential-limits-implies-t1.md).
The family now has empty intersection, so the
[intersection criterion](unique-limits-filtered-intersection.md) applies. $\blacksquare$
