---
name: Metrizable δ-spaces are countable under Borel’s conjecture
kind: implication
hypotheses: [metrizable, delta-space]
conclusion: countable
axioms: [borel-conjecture]
lean_proof: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.countable h2 a1
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.countable
---
## Statement

Under [Borel’s conjecture](../axioms/borel-conjecture.md), every
[metrizable](../properties/metrizable.md) space with the
[Gerlits–Nagy δ property](../properties/delta-space.md) is
[countable](../properties/countable.md).

## Proof

Apply [countability of metrizable images](borel-conjecture-delta-images.md)
to the identity map. $\blacksquare$
