---
name: 'Local relative compactness of collectionwise Hausdorff W-spaces from $\alpha_4$ at infinity and covering conditions'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.w-space, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.submetacompact, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.countably-metacompact, ~arg1.meta-lindelof, arg1.locally-relatively-compact]
status: lean
lean: TopologyByExample.WSpace.relative_four_cwh
lean_proof: >-
  ⟨fun w a c d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w
  (let _ := @TopologyByExample.WSpace.frechet_dSpace X t w c d; inferInstance) a c
  (TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.dSpace d).pts,
  fun w a c z d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w
  (let _ := @TopologyByExample.WSpace.frechet_submeta X t w c d
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.submeta X t z d).pts; inferInstance) a c
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.submeta X t z d).pts,
  fun w a c z m d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w
  (let _ := @TopologyByExample.WSpace.frechet_meta X t w c d
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.metaLindelof X t z m d).pts; inferInstance) a c
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.metaLindelof X t z m d).pts⟩
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md) whose
[one-point compactification](../operators/one-point-compactification.md)
has
[$\alpha_4$](../properties/alpha-4.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
under any of the following hypotheses.

* $X$ is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
* $X$ is [submetacompact](../properties/submetacompact.md) and [$T_0$](../properties/t0.md).
* $X$ is [countably metacompact](../properties/countably-metacompact.md),
  [meta-Lindelöf](../properties/meta-lindelof.md) and $T_0$.

## Proof

Each point has a closed specialisation, by the
[D-space argument](paracompact-collectionwise-hausdorff-van-douwen-d-space-implies-normal.md),
[finite order refinements](t0-submetacompact-nonempty-implies-has-closed-point.md)
or [point-countable refinements and countable metacompactness](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md),
respectively.

The compactification is Fréchet–Urysohn by the [closed discrete set argument](one-point-w-space-closed-discrete-sets.md)
in the first two cases and the [meta-Lindelöf argument](one-point-w-space-meta-lindelof-closed-points.md)
in the third. Hence it is sequential, so the
[closed point test](one-point-w-space-collectionwise-selection.md) applies. $\blacksquare$
