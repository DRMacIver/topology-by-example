---
name: Compact submaximal spaces have finitely many homeomorphism orbits
kind: implication
hypotheses: [compact, submaximal]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.SubmaximalSpace.finite_orbits
---
## Statement

Every [compact](../properties/compact.md)
[submaximal](../properties/submaximal.md) space has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

The whole space has only
[finitely many nonisolated points](submaximal-compact-nonisolated.md).
This [suffices](finite-nonisolated-implies-finitely-many-orbits.md)
since two isolated points whose closures contain the same nonisolated
points can be exchanged by a homeomorphism. $\blacksquare$
