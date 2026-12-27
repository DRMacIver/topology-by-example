---
name: Countable powers of countable complete chains that are not reversed well-orders
family: closed-ray-powers
hypothesis: [few, countable, bottom, top, complete, not-reverse]
order: 7
witness:
  I: ℕ
  A: ℕ∞
witness_proofs:
  few: 'by infer_instance'
  countable: 'by infer_instance'
  bottom: '⟨⊥, isBot_bot⟩'
  top: '⟨⊤, isTop_top⟩'
  complete: 'TopologyByExample.RayPowers.extended_complete'
  not-reverse: 'TopologyByExample.RayPowers.not_reverse_with_top'
example: 'the natural numbers with a last point $\infty$'
example_name: 'the countable closed-ray power of $\omega+1$'
construction: base
lean:
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: a countable closed-ray power of a countable complete chain that is not a reversed well-order
---
## Definition

Choose a nontrivial countable complete lattice that is linearly
ordered, with a nonempty subset having no greatest element. Take the
[countably infinite power](../../families/closed-ray-powers/index.md)
of the closed-ray topology. For example, append a last point to
$\mathbb N$. Every unbounded set of natural numbers has this last
point as supremum, and $\mathbb N$ itself has no greatest element.

## Description

The product has the [fixed-point property](../../families/closed-ray-powers/values/fixed-point-property.md)
but [fails the $d$-space condition](../../families/closed-ray-powers/values/d-space.md).
It has both a [focal point](../../families/closed-ray-powers/values/has-focal-point.md)
and a [generic point](../../families/closed-ray-powers/values/has-generic-point.md).
