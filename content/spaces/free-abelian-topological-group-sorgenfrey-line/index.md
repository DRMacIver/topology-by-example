---
name: Free abelian topological group on the Sorgenfrey line
aliases: ['$A(\mathbb S)$']
construction:
  operator: free-abelian-topological-group
  args: [sorgenfrey-line]
lean:
  type: TopologyByExample.FreeAbelianTopGroup TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Theorems.FreeLindelof
forms:
  subject: the free abelian topological group on the Sorgenfrey line
---
## Definition

Write $A(\mathbb S)$ for the
[free abelian topological group](../../operators/free-abelian-topological-group.md) on the
[Sorgenfrey line](../sorgenfrey-line/index.md).
Its elements are formal sums of finitely many points with integer
coefficients. The empty sum is the identity.

## Description

The [Sorgenfrey line is Lindelöf](../sorgenfrey-line/lindelof.md).
Its square fails to be Lindelöf, so the line
[fails to be $\omega$-Lindelöf](../sorgenfrey-line/omega-lindelof.md).
This [rules out Lindelöfness](../../theorems/free-abelian-topological-group-reflects-omega-lindelof.md)
of $A(\mathbb S)$. The same square also accounts for the
uncountable tightness of [$C_p(\mathbb S)$](../cp-sorgenfrey-line/index.md).
