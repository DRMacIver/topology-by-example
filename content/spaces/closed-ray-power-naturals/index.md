---
name: Countable powers of countable closed-ray spaces with only a least endpoint
family: closed-ray-powers
hypothesis: [few, countable, bottom, no-top]
order: 1
witness:
  I: ℕ
  A: ℕ
witness_proofs:
  few: 'by infer_instance'
  countable: 'by infer_instance'
  bottom: '⟨⊥, isBot_bot⟩'
  no-top: 'TopologyByExample.RayPowers.no_top'
example: 'the usual order on $\mathbb N$'
example_name: 'the countable closed-ray power of $\mathbb N$'
construction: base
lean:
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: a countable power of a countable closed-ray space with a least but no greatest element
---
## Definition

Take the [countably infinite power](../../families/closed-ray-powers/index.md)
of the closed-ray topology of a countable linear order with a least
element and no greatest element. For example, use $\mathbb N$ with
the usual order, so the nonempty open sets of each factor are the
tails $[n,\to)$.

## Description

The product is [compact](../../families/closed-ray-powers/values/compact.md)
and [second countable](../../families/closed-ray-powers/values/second-countable.md),
but [not Baire](../../families/closed-ray-powers/values/not-baire.md).
It has a [focal point](../../families/closed-ray-powers/values/has-focal-point.md)
and [no generic point](../../families/closed-ray-powers/values/not-has-generic-point.md).
