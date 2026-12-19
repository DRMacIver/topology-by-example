---
name: Compactness for countably metacompact meta-Lindelöf limit point compact spaces with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, meta-lindelof, countably-metacompact, limit-point-compact]
conclusion: compact
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.compact_of_meta_countablyMetacompact
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
[limit point compact](../properties/limit-point-compact.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [compact](../properties/compact.md).

## Proof

The [point closure argument](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
shows that singleton closures are compact. Countable metacompactness
makes them countably compact, and a point-countable open refinement
restricts to a countable cover of each singleton closure. Neither step
requires a separation axiom.

The [finite exceptional set argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md)
now gives countable compactness. Indeed, each pair of indistinguishable
points forms an orbit, so only finitely many points have a distinct
indistinguishable partner. A compact singleton closure missing these
points contains a closed point. If a countable cover had no finite
subcover, the same selection of closed points would give an infinite
set without an accumulation point.

The [meta-Lindelöf case of the countable compactness criterion](countably-compact-meta-lindelof-implies-compact.md)
therefore gives compactness. $\blacksquare$
