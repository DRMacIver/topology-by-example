---
name: A disjoint sum of spaces with open orbits has open orbits
kind: transfer
operator: sum
rule: all-implies
property: open-orbits
status: lean
lean: TopologyByExample.HomeoGroups.sum_openOrbits
---
## Statement

If $X$ and $Y$ have [open homeomorphism orbits](../properties/open-orbits.md), then $X \sqcup Y$ has open homeomorphism orbits.

## Proof

Any orbit in $X \sqcup Y$ is a union of images of orbits in $X$ and $Y$, and each summand embeds openly with autohomeomorphisms extending by the identity on the other summand. $\blacksquare$
