---
name: Open orbits are finite in number for spaces with finitely generated homology
kind: implication
hypotheses: [open-orbits, finitely-generated-homology]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.OpenOrbitsSpace.finite_of_fg
---
## Statement

Every space with [open homeomorphism orbits](../properties/open-orbits.md)
and [finitely generated total homology](../properties/finitely-generated-homology.md)
has [finitely many orbits](../properties/finitely-many-orbits.md).

## Proof

The group $H_0(X;\mathbb Z)$ is free abelian on the path components, so there
are only finitely many path components. Each orbit is clopen since its
complement is a union of open orbits. A path that met two orbits would
therefore separate its parameter interval into two nonempty open sets.
Thus each path component lies in one orbit and there are only finitely many orbits. $\blacksquare$
