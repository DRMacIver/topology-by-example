---
name: Finite support extension of the discrete real line
construction:
  operator: finite-support-extension
  args: [discrete-reals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteSupportExtension (WithDiscreteTopology ℝ)
  module: TopologyByExample.Spaces.UltraconnectedSupports
forms:
  subject: the finite support extension of the discrete real line
---
## Definition

Form the [finite support extension](../../operators/finite-support-extension.md)
of the [discrete real line](../discrete-reals/index.md), adjoining one vertex
for each finite subset, including the empty set.

## Description

Any two points have a common specialisation, so the space is
[ultraconnected](../../theorems/finite-support-extension-ultraconnected.md).
Since the original set of points is uncountable and discrete, the extension
[is not weakly Lindelöf](../../theorems/finite-support-extension-weakly-lindelof-discrete.md).
Indeed each original point is isolated, and there is an open cover
each of whose members contains only finitely many original points.
