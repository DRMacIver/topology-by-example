---
name: 'Paracompact Hausdorff locally orderable spaces are completely normal'
kind: implication
hypotheses: [locally-orderable, t2, paracompact]
conclusion: completely-normal-hausdorff
status: lean
lean: TopologyByExample.LocallyOrderableSpace.completelyNormal
cross_ids:
  pi-base: [T000753]
---
## Statement

Every paracompact Hausdorff locally orderable space is completely normal.

## Proof

By regularity, cover the space by open sets whose closures lie in
orderable neighbourhoods. Take a locally finite open refinement and
then the closures of its members. These form a locally finite closed
cover by hereditarily normal spaces.

On restriction to any subspace we obtain a locally finite closed
cover by normal spaces. Such a cover makes the subspace normal. Indeed,
the natural map from the topological sum of the cover members is a
closed surjection by local finiteness, and closed continuous images of
normal spaces are normal.
$\blacksquare$
