---
name: "Repeated attachment of a discrete three-point space to the Hawaiian earring"
construction:
  operator: dense-attachment
  args: [hawaiian-earring, three-point-discrete]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.DenseAttachment.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.DenseAttachment.nontrivial}
lean:
  type: TopologyByExample.DenseAttachment TopologyByExample.HawaiianEarring TopologyByExample.ThreePointDiscrete
  module: TopologyByExample.Spaces.DenseAttachmentExamples
forms:
  subject: "the repeated attachment of a discrete three-point space to the Hawaiian earring"
---
## Definition

Take [the Hawaiian earring](../hawaiian-earring/index.md) as the core $X$ and the [three-point discrete space](../three-point-discrete/index.md) as $T$. In the [repeated dense attachment](../../operators/dense-attachment.md) $\mathcal D(X,T)$ each leaf adds two isolated points to the core.

## Description

This space is [compact](../../theorems/dense-attachment-compact.md) and [Polish](../../theorems/dense-attachment-topology.md), with [dense isolated points](../../theorems/dense-attachment-isolated-points.md). It [fails semilocal simple connectivity](../../theorems/dense-attachment-retracts.md), since this condition fails on the [Hawaiian earring](../hawaiian-earring/semilocally-simply-connected.md).
