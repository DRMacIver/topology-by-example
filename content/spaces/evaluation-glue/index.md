---
name: Double of the evaluation power
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.EvaluationGlue.Space
  module: TopologyByExample.Spaces.General.Bundle30
forms:
  subject: the double of the evaluation power
---
## Definition

Take two copies of the [evaluation power](../evaluation-power/index.md)
$Y=V^{V^{\mathbb N}}$ of the compactified rationals. Identify the
two copies of each evaluation $e_n:g\mapsto g(n)$ and make no other
identifications. Use the quotient topology, so a set is open exactly
when its trace on each copy is open.

## Description

The double is [compact](compact.md) and [weak Hausdorff](weak-hausdorff.md).
It [fails coherence](coherent.md) because the two compact images
intersect in a noncompact set.
