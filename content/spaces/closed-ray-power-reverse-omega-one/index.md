---
name: Countable powers of reversed well-orders of uncountable coinitiality
family: closed-ray-powers
hypothesis: [few, uncountable, no-bottom, top, lower, small, reverse]
order: 6
witness:
  I: ℕ
  A: TopologyByExample.OmegaOneᵒᵈ
witness_proofs:
  few: 'by infer_instance'
  uncountable: '(inferInstance : Uncountable TopologyByExample.OmegaOne)'
  no-bottom: 'TopologyByExample.RayPowers.no_bot'
  top: '⟨⊤, isTop_top⟩'
  lower: 'TopologyByExample.RayPowers.reverse_omega_bounds'
  small: 'TopologyByExample.RayPowers.reverse_omega_size'
  reverse: 'TopologyByExample.RayPowers.omega_reverse'
example: 'the reverse order on $\omega_1$'
example_name: 'the countable closed-ray power of the reversed countable ordinals'
construction: base
lean:
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: a countable closed-ray power of a reversed well-order of uncountable coinitiality
---
## Definition

Choose an uncountable reversed well-order of size at most
$\mathfrak c$ without a least element, in which every countable subset
has a lower bound. Such an order has a greatest element. Take the
[countably infinite power](../../families/closed-ray-powers/index.md)
of its closed-ray topology. For example, reverse $\omega_1$.
Countable suprema of countable ordinals give the required lower bounds.

## Description

The product is [sober](../../families/closed-ray-powers/values/sober.md)
with a [generic point](../../families/closed-ray-powers/values/has-generic-point.md).
It is [sequentially compact](../../families/closed-ray-powers/values/sequentially-compact.md)
but [not Lindelöf](../../families/closed-ray-powers/values/not-lindelof.md).
It has [countable $\pi$-weight](../../families/closed-ray-powers/values/countable-pi-weight.md).
