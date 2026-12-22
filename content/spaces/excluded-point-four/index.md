---
name: 'Four-point excluded point space'
aliases: []
construction:
  operator: open-extension
  args: [three-point-discrete]
lean:
  type: "TopologyByExample.OpenExtension (Fin 3)"
  module: TopologyByExample.Theorems.DoorSymmetry
forms:
  subject: 'the four-point excluded point space'
---
## Definition

Adjoin a point $p$ to the [three-point discrete space](../three-point-discrete/index.md) by taking its [open extension](../../operators/open-extension.md). The open sets are the whole space and the sets that do not contain $p$.

## Description

The space is a finite [almost discrete](../../theorems/open-extension-almost-discrete.md) space, since $p$ is its only point that is not isolated. The three ordinary points can be permuted arbitrarily, so its homeomorphism group is the symmetric group $S_3$.
