---
name: Free topological group on the Sorgenfrey line
aliases: ['$F(\mathbb S)$']
construction:
  operator: free-topological-group
  args: [sorgenfrey-line]
lean:
  type: TopologyByExample.FreeTopGroup TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Theorems.FreeLindelof
forms:
  subject: the free topological group on the Sorgenfrey line
---
## Definition

Write $F(\mathbb S)$ for the
[free topological group](../../operators/free-topological-group.md) on the
[Sorgenfrey line](../sorgenfrey-line/index.md).
Its elements are reduced words in points of the space and their
formal inverses. The empty word is the identity.

## Description

The [Sorgenfrey line is Lindelöf](../sorgenfrey-line/lindelof.md).
Its square fails to be Lindelöf, so the line
[fails to be $\omega$-Lindelöf](../sorgenfrey-line/omega-lindelof.md).
This [rules out Lindelöfness](../../theorems/free-topological-group-reflects-omega-lindelof.md)
of $F(\mathbb S)$. The same square also accounts for the
uncountable tightness of [$C_p(\mathbb S)$](../cp-sorgenfrey-line/index.md).
