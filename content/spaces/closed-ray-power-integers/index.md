---
name: Countable powers of countable transitive orders without endpoints
family: closed-ray-powers
hypothesis: [few, countable, no-bottom, no-top, transitive]
order: 3
witness:
  I: ℕ
  A: ℤ
witness_proofs:
  few: 'by infer_instance'
  countable: 'by infer_instance'
  no-bottom: 'TopologyByExample.RayPowers.no_bot'
  no-top: 'TopologyByExample.RayPowers.no_top'
  transitive: 'TopologyByExample.RayPowers.transitive_add'
example: 'the usual order on $\mathbb Z$'
example_name: 'the countable closed-ray power of $\mathbb Z$'
construction: base
lean:
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: a countable closed-ray power of a countable transitive order without endpoints
---
## Definition

Take the [countably infinite power](../../families/closed-ray-powers/index.md)
of the closed-ray topology on a countable linear order without endpoints
whose order automorphisms act transitively. For example, use
$\mathbb Z$, where translations act transitively.

## Description

This [homogeneous](../../families/closed-ray-powers/values/homogeneous.md)
space is [second countable](../../families/closed-ray-powers/values/second-countable.md).
It is [not Baire](../../families/closed-ray-powers/values/not-baire.md)
and [nowhere locally compact](../../families/closed-ray-powers/values/nowhere-locally-compact.md).
It is [contractible](../../families/closed-ray-powers/values/contractible.md)
and [fails the fixed-point property](../../families/closed-ray-powers/values/not-fixed-point-property.md).
