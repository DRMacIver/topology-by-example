---
name: Four-point discrete space
aliases:
- discrete four-point space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete
  module: TopologyByExample.Spaces.SmallPropertySetWitnesses
forms:
  subject: the four-point discrete space
---
## Definition

The **four-point discrete space** is the four-element set $\{0, 1, 2, 3\}$ equipped with the discrete topology.

## Description

Every subset is open and every bijection is a homeomorphism, so the homeomorphism group is the symmetric group $S_4$. The space is [discrete](discrete.md), [finite](finite.md), and has [at least four points](at-least-four-points.md).
