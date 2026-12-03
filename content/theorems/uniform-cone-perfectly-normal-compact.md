---
name: Compact perfectly normal Hausdorff spaces have perfectly normal uniform-height cones
kind: transfer
operator: uniform-cone
clauses:
- [~arg1.compact, ~arg1.t2, ~arg1.perfectly-normal, result.perfectly-normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.UniformCone.perfectlyNormalSpace
lean_proof: fun _ _ _ ↦ TopologyByExample.UniformCone.perfectlyNormalSpace
---
## Statement

The uniform-height cone over a nonempty compact Hausdorff perfectly normal
space is perfectly normal.

## Proof

The product $X\times[0,1]$ is
[perfectly normal](compact-perfectly-normal-product.md), since both factors
are compact Hausdorff and perfectly normal and the real interval has a
countable base. The cylinder collapse is a continuous surjection onto the
[Hausdorff cone](uniform-cone-t2.md). A Hausdorff continuous image of a compact
perfectly normal space is [perfectly normal](compact-perfectly-normal-image.md).
$\blacksquare$
