---
name: Pseudocompactness and the principal heights
order: 19
status: lean
lean: TopologyByExample.LevelRefinement.Beta.pseudocompact_iff
---
## Statement

The refinement $X_h$ is pseudocompact if and only if the principal
ultrafilters have bounded height.

## Proof

*Bounded principal heights imply pseudocompactness.*
The principal ultrafilters are [dense](dense-principals.md)
and [relatively compact](../../../theorems/level-ideal-relative-compactness.md).
Together these properties [give pseudocompactness](../../../theorems/dense-relatively-compact-pseudocompact.md).

*Unbounded principal heights preclude pseudocompactness.*
Take one principal ultrafilter from each level that contains one.
The resulting infinite set $S$ is small, since its points have
disjoint singleton neighbourhoods in $\beta\mathbb N$. In $X_h$
the set $S$ is therefore closed, and each of its points is
[isolated](isolated.md). The function equal to $h$ on $S$ and
zero off $S$ is continuous and unbounded. $\blacksquare$
