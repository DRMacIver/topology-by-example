---
name: The crossed extension of the word incidence space
construction:
  operator: crossed-extension
  args: [scott-incidence]
lean:
  type: TopologyByExample.CrossedExtension TopologyByExample.ScottIncidence.Space
  module: TopologyByExample.Spaces.CrossedIncidences
forms:
  subject: the crossed extension of the word incidence space
---
## Definition

Take the [crossed extension](../../operators/crossed-extension.md)
of the [space of chains tested by finite binary words](../scott-incidence/index.md).
Each word, each point on a chain, each foot, each tip and the original
root have their own root columns.

## Description

This [submetacompact](submetacompact.md) space is
[hyperconnected](../../theorems/crossed-extension-hyperconnected.md).
It cannot be [meta-Lindelöf](../../theorems/crossed-extension-meta-lindelof.md),
since this would give the same property to the
[closed subspace of chains and words](../scott-incidence/meta-lindelof.md).
