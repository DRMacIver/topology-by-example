---
name: Open orbits are finite in number when the Euler characteristic vanishes
kind: implication
hypotheses: [open-orbits, euler-characteristic-zero]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.OpenOrbitsSpace.finite_of_euler
---
## Statement

Every space with [open homeomorphism orbits](../properties/open-orbits.md)
and [vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
has [finitely many orbits](../properties/finitely-many-orbits.md).

## Proof

The hypothesis on the Euler characteristic includes finite dimensionality of
$H_0(X;\mathbb Q)$. Its basis of path components is therefore finite. The
orbits partition $X$ into open sets, so each path component lies in just one
orbit by connectedness. Hence the orbits too are finite in number. $\blacksquare$
