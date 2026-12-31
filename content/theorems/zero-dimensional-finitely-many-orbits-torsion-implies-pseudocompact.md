---
name: Finite-order homeomorphisms and finitely many orbits force pseudocompactness in zero-dimensional spaces
kind: implication
hypotheses: [zero-dimensional, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.HomeoGroups.pseudocompact_of_finiteOrbits_torsion
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) space
with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
is [pseudocompact](../properties/pseudocompact.md).

## Proof

Given a continuous real function $g$, both $g$ and $-g$ are
[bounded above on every orbit](zero-dimensional-torsion-bounded-on-orbits.md).
There are only finitely many orbits, so the bounds give global upper
and lower bounds for $g$. $\blacksquare$
