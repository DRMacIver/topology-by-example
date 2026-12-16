---
name: Open extension of the Sorgenfrey plane
construction:
  operator: open-extension
  args: [sorgenfrey-plane]
lean:
  type: "TopologyByExample.OpenExtension (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)"
  module: TopologyByExample.Operators.ConsolidatedPart02
forms:
  subject: the open extension of the Sorgenfrey plane
---
## Definition

The space is the [open extension](../../operators/open-extension.md) of the [Sorgenfrey plane](../sorgenfrey-plane/index.md): $(\mathbb{S} \times \mathbb{S})^{\triangledown}$.

## Description

The Sorgenfrey plane is not normal, whereas its open extension is [ultraconnected](../../theorems/open-extension-ultraconnected.md) and therefore [normal](../../theorems/open-extension-normal.md).
