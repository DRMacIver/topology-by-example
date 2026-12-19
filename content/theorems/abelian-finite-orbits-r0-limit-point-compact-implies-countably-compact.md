---
name: Countable compactness for R₀ limit point compact spaces with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, r0, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.countablyCompact_of_r0
---
## Statement

Every [R₀](../properties/r0.md)
[limit point compact](../properties/limit-point-compact.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [countably compact](../properties/countably-compact.md).

## Proof

The closure of a singleton is indiscrete by R₀ and hence compact.

The [finite exceptional set argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md)
now gives countable compactness. Indeed, each pair of indistinguishable
points forms an orbit, so only finitely many points have a distinct
indistinguishable partner. A compact singleton closure missing these
points contains a closed point. If a countable cover had no finite
subcover, the same selection of closed points would give an infinite
set without an accumulation point. $\blacksquare$
