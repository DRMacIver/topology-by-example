---
name: Evaluation power of the compactified rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.EvaluationGlue.Ambient
  module: TopologyByExample.Spaces.General.Bundle30
forms:
  subject: the evaluation power of the compactified rationals
---
## Definition

Let $V$ be the [one-point compactification of the rationals](../opc-rationals/index.md).
Use the product topology on $Y=V^{V^{\mathbb N}}$. Each sequence
$g$ in $V$ indexes a coordinate. For $n\in\mathbb N$ put $e_n(g)=g(n)$.

## Description

This [compact](compact.md) [weak Hausdorff](weak-hausdorff.md)
space contains a [noncompact set of evaluations](../../theorems/evaluation-points-noncompact.md).
Every [compact Hausdorff image](../../theorems/evaluation-points-compact-images.md)
meets that set only finitely, since $V$ is countable, weak Hausdorff
and non-Hausdorff. This makes the evaluations suitable for
[doubling](../evaluation-glue/index.md).
