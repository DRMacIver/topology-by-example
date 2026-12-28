---
name: "Repeated attachment of a discrete three-point space to the real projective plane"
construction:
  operator: dense-attachment
  args: [real-projective-plane, three-point-discrete]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.DenseAttachment.nonempty, lean_proof: "by have := TopologyByExample.RealProjectivePlane.nonempty; exact TopologyByExample.DenseAttachment.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.DenseAttachment.nontrivial, lean_proof: "by have := TopologyByExample.RealProjectivePlane.nonempty; exact TopologyByExample.DenseAttachment.nontrivial"}
lean:
  type: TopologyByExample.DenseAttachment TopologyByExample.RealProjectivePlane TopologyByExample.ThreePointDiscrete
  module: TopologyByExample.Spaces.DenseAttachmentExamples
forms:
  subject: "the repeated attachment of a discrete three-point space to the real projective plane"
---
## Definition

Take [the real projective plane](../real-projective-plane/index.md) as the core $X$ and the [three-point discrete space](../three-point-discrete/index.md) as $T$. In the [repeated dense attachment](../../operators/dense-attachment.md) $\mathcal D(X,T)$ each leaf adds two isolated points to the core.

## Description

This space is [compact](../../theorems/dense-attachment-compact.md) and [Polish](../../theorems/dense-attachment-topology.md), with [dense isolated points](../../theorems/dense-attachment-isolated-points.md). The core is a [retract](../../theorems/dense-attachment-retracts.md). Thus the [torsion in the homology of the projective plane](../real-projective-plane/torsion-free-homology.md) survives in the attachment.
