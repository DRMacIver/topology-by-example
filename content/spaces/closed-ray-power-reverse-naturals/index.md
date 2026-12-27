---
name: Countable powers of countable reversed well-orders without a least point
family: closed-ray-powers
hypothesis: [few, countable, no-bottom, top, reverse]
order: 2
witness:
  I: ℕ
  A: ℕᵒᵈ
witness_proofs:
  few: 'by infer_instance'
  countable: 'by infer_instance'
  no-bottom: 'TopologyByExample.RayPowers.no_bot'
  top: '⟨⊤, isTop_top⟩'
  reverse: 'TopologyByExample.RayPowers.naturals_reverse'
example: 'the reverse order on $\mathbb N$'
example_name: 'the countable closed-ray power of the reversed natural numbers'
construction: base
lean:
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: a countable closed-ray power of a countable reversed well-order without a least point
---
## Definition

Take the [countably infinite power](../../families/closed-ray-powers/index.md)
of the closed-ray topology of a countable reversed well-order without
a least point. It has a greatest point. For example, reverse the
natural numbers, so the nonempty proper open sets of a factor
are $\{0,\ldots,n\}$.

## Description

This power is [sober](../../families/closed-ray-powers/values/sober.md)
and [Baire](../../families/closed-ray-powers/values/baire.md).
It is [Lindelöf](../../families/closed-ray-powers/values/lindelof.md)
but [not Menger](../../families/closed-ray-powers/values/not-menger.md).
It has a [generic point](../../families/closed-ray-powers/values/has-generic-point.md)
and [no closed point](../../families/closed-ray-powers/values/not-has-closed-point.md).
