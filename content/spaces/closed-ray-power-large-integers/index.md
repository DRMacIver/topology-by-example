---
name: Continuum powers of countable transitive orders without endpoints
family: closed-ray-powers
hypothesis: [continuum, countable, no-bottom, no-top, transitive]
order: 8
witness:
  I: ℝ
  A: ℤ
witness_proofs:
  continuum: 'Cardinal.mk_real'
  countable: 'by infer_instance'
  no-bottom: 'TopologyByExample.RayPowers.no_bot'
  no-top: 'TopologyByExample.RayPowers.no_top'
  transitive: 'TopologyByExample.RayPowers.transitive_add'
example: '$\mathbb Z$ with coordinates indexed by $\mathbb R$'
example_name: 'the continuum closed-ray power of $\mathbb Z$'
construction: base
lean:
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: a continuum closed-ray power of a countable transitive order without endpoints
---
## Definition

Choose a countable linear order without endpoints whose order
automorphisms act transitively. Take the
[power of its closed-ray topology](../../families/closed-ray-powers/index.md)
with $\mathfrak c$ coordinates. For example, use the integers with
their translation action and take the reals as index set.

## Description

This [homogeneous](../../families/closed-ray-powers/values/homogeneous.md)
space is [separable](../../families/closed-ray-powers/values/separable.md)
but [not Lindelöf](../../families/closed-ray-powers/values/large-not-lindelof.md).
It fails both [countable tightness](../../families/closed-ray-powers/values/not-countable-tightness.md)
and [countable $\pi$-character](../../families/closed-ray-powers/values/not-countable-pi-character.md).
