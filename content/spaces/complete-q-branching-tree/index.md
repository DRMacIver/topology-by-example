---
name: 'Complete $\mathbb{Q}$-branching metric tree'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.completeQBranchingTree_not_sigmaCompact)"}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: 'the complete $\mathbb{Q}$-branching metric tree'
---
## Definition

Construct an $\mathbb{R}$-tree by starting from a unit segment and recursively attaching countably infinitely many child segments of half the parent length at every rational interior point of every edge; take the metric completion of the resulting tree in the path metric.

## Description

This space is a completely metrizable, separable (Polish) space that is nowhere locally compact and not $\sigma$-compact, yet has the fixed-point property because the geometrically decaying branch lengths force every continuous self-map to fix a point.
