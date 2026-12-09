---
name: A product of spaces with open orbits has open orbits
kind: transfer
operator: product
rule: all-implies
property: open-orbits
status: lean
lean: TopologyByExample.HomeoGroups.prod_openOrbits
---
## Statement

If $X$ and $Y$ have [open homeomorphism orbits](../properties/open-orbits.md), then $X \times Y$ has open homeomorphism orbits.

## Proof

Around any point $(x, y) \in X \times Y$, the product of the open orbits of $x$ and $y$ is an open neighbourhood contained in the orbit of $(x, y)$. $\blacksquare$
