---
name: Integer Scott chain with private leaves
construction:
  operator: private-extension
  args: [integer-scott]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrivateExtension TopologyByExample.IntegerScott
  module: TopologyByExample.Spaces.ScottLeaves
forms:
  subject: the integer Scott chain with private leaves
---
## Definition

Take the [integers with a greatest point in the Scott topology](../integer-scott/index.md)
and adjoin two [private leaves](../../operators/private-extension.md)
to each point, including $\infty$. Each leaf is isolated. A basic
neighbourhood of an original point consists of a tail containing
that point together with both leaves over each point of the tail.

## Description

The space [contracts to the greatest point of the chain](contractible.md).
It has [finitely many homeomorphism orbits](../../theorems/private-extension-finitely-many-orbits.md)
and its [compact-open homeomorphism group](compact-open-homeo-group.md)
is a topological group. The [cover by tails](../integer-scott/countably-metacompact.md)
still has [no point-finite open refinement](../../theorems/private-extension-countably-metacompact.md)
after expanding each tail to include its leaves.
