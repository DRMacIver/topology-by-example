---
name: 'Hemicompactness of collectionwise Hausdorff D-spaces with a weak base at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weakly-first-countable, ~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, arg1.hemicompact]
status: lean
lean: TopologyByExample.OnePointTests.hemi_stages_dSpace
lean_proof: "fun w c h ↦ @TopologyByExample.OnePointTests.hemi_stages_dSpace X t w c h"
---
## Statement

Suppose $X$ is a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
If its [one-point compactification](../operators/one-point-compactification.md)
is [weakly first countable](../properties/weakly-first-countable.md),
then $X$ is [hemicompact](../properties/hemicompact.md).

## Proof

The weak base gives [countable extent](one-point-weak-first-countability.md),
so $X$ is [Lindelöf](countable-extent-van-douwen-d-space-implies-lindelof.md).
Every relatively compact subset, in particular every compact subset,
has [compact closure](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md).
Thus the [countable family of relatively compact sets](one-point-weak-relative-stages.md)
contains every compact subset in one of its members. Taking closures
gives a countable cofinal family of compact sets. $\blacksquare$
