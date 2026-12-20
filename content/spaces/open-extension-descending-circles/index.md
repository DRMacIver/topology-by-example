---
name: Open extension of the descending circles
construction:
  operator: open-extension
  args: [descending-circles]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension TopologyByExample.DescendingCircles.Point
  module: TopologyByExample.Theorems.PairPointed
forms:
  subject: the open extension of the descending circles
---
## Definition

Adjoin a point $q$ to the [descending circles](../descending-circles/index.md)
$D$ by [open extension](../../operators/open-extension.md).
The open sets are the open subsets of $D$ and the whole space
$D\cup\{q\}$.

## Description

The new point allows [contractions fixing any prescribed point](pointed-contractions.md).
Yet the [failure of simply connected neighbourhoods at $p$ in $D$](../descending-circles/weakly-locally-simply-connected.md)
prevents a simply connected open basis in the extension by the
[open extension criterion](../../theorems/open-extension-locally-simply-connected.md).
