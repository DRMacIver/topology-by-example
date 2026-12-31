---
name: Local connectedness with Hausdorff neighbourhoods and a compact open basis
kind: implication
hypotheses: [compact-open-basis, locally-hausdorff, locally-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.LocallyHausdorffSpace.discrete
---
## Statement

A [locally Hausdorff](../properties/locally-hausdorff.md),
[locally connected](../properties/locally-connected.md) space with a
[compact open basis](../properties/compact-open-basis.md) is
[discrete](../properties/discrete.md).

## Proof

Fix a point and choose a connected open neighbourhood $V$ of it
inside a Hausdorff neighbourhood. The compact open sets of the ambient
space contained in $V$ form a basis there. Each is closed in $V$
by Hausdorffness, so any two distinct points of $V$ could be separated
by a clopen set. Connectedness therefore makes $V$ a singleton. $\blacksquare$
