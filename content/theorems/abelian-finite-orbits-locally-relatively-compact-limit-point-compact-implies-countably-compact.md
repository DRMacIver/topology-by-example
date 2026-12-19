---
name: Countable compactness for locally relatively compact limit point compact spaces with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, locally-relatively-compact, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.countablyCompact_of_local
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[limit point compact](../properties/limit-point-compact.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [countably compact](../properties/countably-compact.md).

## Proof

Each singleton lies in a closed compact neighbourhood, so its closure
is compact as a closed subset of that neighbourhood.

The [finite exceptional set argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md)
now gives countable compactness. Indeed, each pair of indistinguishable
points forms an orbit, so only finitely many points have a distinct
indistinguishable partner. A compact singleton closure missing these
points contains a closed point. If a countable cover had no finite
subcover, the same selection of closed points would give an infinite
set without an accumulation point. $\blacksquare$
