---
name: A product of spaces with finitely many orbits has finitely many orbits
kind: transfer
operator: product
rule: all-implies
property: finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.prod_finitelyManyOrbits
---
## Statement

If $X$ and $Y$ have [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md), then $X \times Y$ has finitely many homeomorphism orbits.

## Proof

The product of finite sets of orbit representatives for $X$ and $Y$ meets every orbit of $X \times Y$ via product autohomeomorphisms $f \times g$. $\blacksquare$
