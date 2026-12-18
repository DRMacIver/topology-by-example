---
name: A nonempty T₀ space with a torsion homeomorphism group and finitely many orbits has a closed point
kind: implication
hypotheses: [t0, torsion-homeomorphism-group, finitely-many-orbits]
conditions: [nonempty]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_of_t0_torsion_finitelyManyOrbits
---
## Statement

Every nonempty [T₀](../properties/t0.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
[has a closed point](../properties/has-closed-point.md).

## Proof

In the specialisation order $x\le y$ if $x\in\overline{\{y\}}$, each
orbit is [an antichain](t0-torsion-finitely-many-orbits-implies-d-space.md).
A strictly descending chain visits each orbit at most once, so starting at
any point and descending must lead to a minimal point $p$.
Then $\overline{\{p\}}=\{x:x\le p\}=\{p\}$. $\blacksquare$
