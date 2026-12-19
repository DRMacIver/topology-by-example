---
name: Private extension of the countable ordinals with an upper-ray endpoint
construction:
  operator: private-extension
  args: [omega-one-top-noetherian]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrivateExtension TopologyByExample.OmegaOneTopNoetherian
  module: TopologyByExample.Theorems.PrivateRay
forms:
  subject: the private extension of the countable ordinals with an upper-ray endpoint
---
## Definition

Form the [private extension](../../operators/private-extension.md) of the
[countable ordinals with an upper-ray endpoint](../omega-one-top-noetherian/index.md).
Give every ordinal, including $\omega_1$, two isolated leaves. A basic
neighbourhood of an ordinal consists of a ray $[\alpha,\omega_1]$
containing it, with $\alpha$ countable, together with both leaves of
every point of that ray.

## Description

The extension is [compact](../../theorems/private-extension-compact.md)
and has a [regular open basis](../../theorems/private-extension-basis.md).
It is [well-based](../../theorems/private-extension-well-based.md), since
the original rays are well-ordered by reverse inclusion. Yet the
[failure of compact generation](../omega-one-top-noetherian/k2-space.md)
in the original space [persists](../../theorems/private-extension-k2-space.md).
