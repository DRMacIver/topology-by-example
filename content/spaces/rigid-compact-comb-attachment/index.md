---
name: Rigid compact comb attachment
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.Spaces.RigidCompactCombAttachment.not_locallyConnectedSpace)"}
lean:
  type: TopologyByExample.Spaces.RigidCompactCombAttachment.Space
  module: TopologyByExample.Spaces.RigidCompactCombAttachment
forms:
  subject: the rigid compact comb attachment
---
## Definition

The compact metrizable space obtained by applying the rigid attachment construction along a countable dense sequence in the product of the [comb space](../comb-space/index.md) with the [unit interval](../unit-interval/index.md).

## Description

Crossing the comb space with $[0,1]$ removes all cut points, enabling the rigid attachment construction to produce a rigid, compact, contractible, completely metrizable separable space. Because it retracts continuously onto the comb space and every continuous surjection between compact Hausdorff spaces is a quotient map, the resulting space is not locally connected.
