---
name: Continuum powers of countable complete reversed well-orders
family: closed-ray-powers
hypothesis: [continuum, countable, bottom, top, complete, reverse]
order: 9
witness:
  I: ℝ
  A: Fin 3
witness_proofs:
  continuum: 'Cardinal.mk_real'
  countable: 'by infer_instance'
  bottom: '⟨⊥, isBot_bot⟩'
  top: '⟨⊤, isTop_top⟩'
  complete: 'TopologyByExample.RayPowers.finite_complete'
  reverse: 'TopologyByExample.RayPowers.finite_reverse'
example: 'the three-element chain with coordinates indexed by $\mathbb R$'
example_name: 'the continuum closed-ray power of the three-element chain'
construction: base
lean:
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: a continuum closed-ray power of a countable complete reversed well-order
---
## Definition

Choose a countable linearly ordered complete lattice with at least
two points in which every nonempty subset has a greatest element.
Take the [power of its closed-ray topology](../../families/closed-ray-powers/index.md)
with $\mathfrak c$ coordinates. For example, take the three-element
order $0<1<2$ and index the coordinates by the reals.

## Description

The product is [compact](../../families/closed-ray-powers/values/compact.md)
and [sober](../../families/closed-ray-powers/values/sober.md), with the
[fixed-point property](../../families/closed-ray-powers/values/fixed-point-property.md).
It has [cardinality $2^{\mathfrak c}$](../../families/closed-ray-powers/values/cardinality-2-to-c.md)
and [uncountable tightness](../../families/closed-ray-powers/values/not-countable-tightness.md).
For the two-element chain the product is the
[continuum power of the Sierpiński space](../sierpinski-continuum-power/index.md).
