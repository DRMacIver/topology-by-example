---
name: Countable powers of closed-ray spaces with least element and uncountable cofinality
family: closed-ray-powers
hypothesis: [few, uncountable, bottom, no-top, upper, small]
order: 5
witness:
  I: ℕ
  A: TopologyByExample.OmegaOne
witness_proofs:
  few: 'by infer_instance'
  uncountable: 'by infer_instance'
  bottom: '⟨⊥, isBot_bot⟩'
  no-top: 'TopologyByExample.RayPowers.no_top'
  upper: 'TopologyByExample.RayPowers.omega_bounds'
  small: 'TopologyByExample.RayPowers.omega_size'
example: 'the first uncountable ordinal $\omega_1$'
example_name: 'the countable closed-ray power of $\omega_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: a countable closed-ray power of an order with least element and uncountable cofinality
---
## Definition

Choose an uncountable linear order of size at most $\mathfrak c$
with a least element and no greatest element, in which every countable
subset has an upper bound. Take the
[countably infinite power](../../families/closed-ray-powers/index.md)
of its closed-ray topology. For example, use the
[closed rays of $\omega_1$](../closed-ray-omega-one/index.md).
The supremum of countably many countable ordinals is countable.

## Description

The power is [compact](../../families/closed-ray-powers/values/compact.md),
[first countable](../../families/closed-ray-powers/values/first-countable.md)
and [Baire](../../families/closed-ray-powers/values/baire.md), but
[not separable](../../families/closed-ray-powers/values/not-separable.md).
It is [not a $d$-space](../../families/closed-ray-powers/values/d-space.md).
