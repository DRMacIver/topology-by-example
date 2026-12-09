---
name: A disjoint sum of spaces with finitely many orbits has finitely many orbits
kind: transfer
operator: sum
rule: all-implies
property: finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.sum_finitelyManyOrbits
---
## Statement

If $X$ and $Y$ have [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md), then $X \sqcup Y$ has finitely many homeomorphism orbits.

## Proof

Every orbit of $X \sqcup Y$ meets at least one orbit of $X$ or of $Y$, so the number of orbits of $X \sqcup Y$ is at most the sum of the numbers of orbits of $X$ and $Y$. $\blacksquare$
