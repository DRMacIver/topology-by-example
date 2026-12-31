---
name: 'Fréchet–Urysohn one-point compactifications of collectionwise Hausdorff W-spaces that are D-spaces or submetacompact'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.w-space, ~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, result.frechet-urysohn]
  - [~arg1.w-space, ~arg1.collectionwise-hausdorff, ~arg1.submetacompact, ~arg1.t0, result.frechet-urysohn]
status: lean
lean: TopologyByExample.WSpace.frechet_support
lean_proof: >-
  ⟨@TopologyByExample.WSpace.frechet_dSpace X t,
  fun w c d z ↦ @TopologyByExample.WSpace.frechet_submeta X t w c d
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.submeta X t z d).pts⟩
---
## Statement

Suppose $X$ is a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md). Its
[one-point compactification](../operators/one-point-compactification.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md) if $X$ is either
a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
or a [submetacompact](../properties/submetacompact.md)
[$T_0$](../properties/t0.md) space.

## Proof

The space $X$ is [Fréchet–Urysohn](w-space-implies-frechet-urysohn.md),
so it has countable tightness. This passes to the compactification
in both the [D-space case](one-point-van-douwen-d-space-countable-properties.md)
and the [submetacompact case](one-point-submetacompact-countable-properties.md).

In a D-space each point [specialises to a closed point](paracompact-collectionwise-hausdorff-van-douwen-d-space-implies-normal.md)
and the closure of a countable set is
[Lindelöf](collectionwise-hausdorff-d-space-separable-closures.md)
by the countability of a disjoint family of nonempty open sets
in a separable space.

A submetacompact $T_0$ space also has
[closed specialisations](t0-submetacompact-nonempty-implies-has-closed-point.md).
The closure of a countable set inherits submetacompactness by
extending any open cover by the open complement and restricting
the refinements. It is separable and collectionwise Hausdorff,
so it has [countable extent](collectionwise-hausdorff-countable-chain-condition-implies-countable-extent.md)
and is [Lindelöf](t0-submetacompact-countable-extent-implies-lindelof.md).
Now apply the [separable subspace argument](one-point-w-space-separable-support.md). $\blacksquare$
