---
name: A generic point and finitely many orbits of a torsion group give fixed points under T₀
kind: implication
hypotheses: [has-generic-point, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.fixedPointProperty_of_generic_t0_torsion_finitelyManyOrbits
---
## Statement

Every [T₀](../properties/t0.md) space with a
[generic point](../properties/has-generic-point.md), a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

In the specialisation order $y\le x$ if $y\in\overline{\{x\}}$, each
orbit is [an antichain](t0-torsion-finitely-many-orbits-implies-d-space.md).
A strictly descending chain visits each orbit at most once, so every
nonempty subset has a minimal element.

Given a continuous map $f:X\to X$, the set $S=\{x:f(x)\le x\}$
contains the generic point, the greatest element of $X$. Choose a
minimal $x\in S$. By continuity $f(f(x))\le f(x)$, so $f(x)\in S$.
Minimality now gives $f(x)=x$. $\blacksquare$
