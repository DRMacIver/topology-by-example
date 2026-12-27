---
name: Countable powers of uncountable transitive orders of countable cofinality and coinitiality
family: closed-ray-powers
hypothesis: [few, uncountable, small, no-bottom, no-top, transitive, cofinal, coinitial]
order: 4
witness:
  I: ℕ
  A: ℝ
witness_proofs:
  few: 'by infer_instance'
  uncountable: 'by infer_instance'
  small: 'Cardinal.mk_real.le'
  no-bottom: 'TopologyByExample.RayPowers.no_bot'
  no-top: 'TopologyByExample.RayPowers.no_top'
  transitive: 'TopologyByExample.RayPowers.transitive_add'
  cofinal: 'TopologyByExample.RayPowers.real_cofinal'
  coinitial: 'TopologyByExample.RayPowers.real_coinitial'
example: 'the usual order on $\mathbb R$'
example_name: 'the countable closed-ray power of $\mathbb R$'
construction: base
lean:
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: a countable closed-ray power of an uncountable transitive order of countable cofinality and coinitiality
---
## Definition

Choose an uncountable linear order of size at most $\mathfrak c$,
without endpoints, with countable cofinal and coinitial subsets,
and with transitive order automorphism group. Take the
[countably infinite power](../../families/closed-ray-powers/index.md)
of its closed-ray topology. For example, use the usual order on the
reals. Translations act transitively and the integers are both
cofinal and coinitial.

## Description

The product is [homogeneous](../../families/closed-ray-powers/values/homogeneous.md)
and has [countable $\pi$-weight](../../families/closed-ray-powers/values/countable-pi-weight.md)
but is [not second countable](../../families/closed-ray-powers/values/not-second-countable.md).
It is [Lindelöf](../../families/closed-ray-powers/values/lindelof.md)
and [not Menger](../../families/closed-ray-powers/values/not-menger.md).
