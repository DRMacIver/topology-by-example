---
name: The crossed extension of the clique incidence space
construction:
  operator: crossed-extension
  args: [clique-incidence]
lean:
  type: TopologyByExample.CrossedExtension TopologyByExample.ScottCliqueIncidence
  module: TopologyByExample.Spaces.CrossedIncidences
forms:
  subject: the crossed extension of the clique incidence space
---
## Definition

Take the [crossed extension](../../operators/crossed-extension.md)
of the [clique incidence space](../clique-incidence/index.md).
In particular, each test $(w,C)$ has its own root column, even
when several tests have the same word $w$.

## Description

The space is [submetacompact](submetacompact.md) and
[hyperconnected](../../theorems/crossed-extension-hyperconnected.md).
It inherits the [meta-Lindelöf property](../../theorems/crossed-extension-meta-lindelof.md)
of the [clique incidence space](../clique-incidence/meta-lindelof.md).
It cannot be [metacompact](../../theorems/crossed-extension-metacompact.md)
since [the original space is not](../clique-incidence/metacompact.md).
