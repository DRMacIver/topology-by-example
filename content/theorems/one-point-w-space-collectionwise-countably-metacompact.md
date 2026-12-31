---
name: 'Local relative compactness of countably metacompact T₀ W-spaces from selection at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.countably-metacompact, ~arg1.has-countable-dispersion-set, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.sequential, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.countably-metacompact, ~arg1.has-countable-dispersion-set, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.countably-metacompact, ~arg1.countable-dimensional, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.sequential, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.countably-metacompact, ~arg1.countable-dimensional, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.countably-metacompact, ~arg1.delta-set-space, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.sequential, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.countably-metacompact, ~arg1.delta-set-space, arg1.locally-relatively-compact]
status: lean
lean: TopologyByExample.WSpace.relative_four_cwh
lean_proof: >-
  ⟨fun w f c z m d ↦ @TopologyByExample.WSpace.relative_fan_cwh X t w f c
  (@TopologyByExample.DispersionMinimal.closedPoint X t d m z),
  fun w s a c z m d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w s a c
  (@TopologyByExample.DispersionMinimal.closedPoint X t d m z),
  fun w f c z m d ↦ @TopologyByExample.WSpace.relative_fan_cwh X t w f c
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_dimension_points X t z m d),
  fun w s a c z m d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w s a c
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_dimension_points X t z m d),
  fun w f c z m d ↦ @TopologyByExample.WSpace.relative_fan_cwh X t w f c
  (@TopologyByExample.WSpace.closed_delta_points X t z m d),
  fun w s a c z m d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w s a c
  (@TopologyByExample.WSpace.closed_delta_points X t z m d)⟩
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[$T_0$](../properties/t0.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md). Suppose the
[one-point compactification](../operators/one-point-compactification.md)
has [countable fan tightness](../properties/countable-fan-tightness.md)
or is [sequential](../properties/sequential.md) with
[$\alpha_4$](../properties/alpha-4.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
under any of the following hypotheses.

* $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
* $X$ has [countable dimension](../properties/countable-dimensional.md).
* $X$ is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

In the first two cases every point has a closed specialisation by
the [dispersion argument](dispersion-closed-specialisation.md) or the
[dimension argument](t0-countably-metacompact-countable-dimensional-closed-point.md).
In the last, every point closure is
[countably compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
and thus [compact](countably-compact-delta-set-space-imply-compact.md)
by the hereditary $\Delta$ property. By compactness and Zorn's lemma
it contains a minimal nonempty closed set, a singleton by $T_0$.

In the fan tightness case, countable compact subsets of $X$ have
[compact closure](collectionwise-hausdorff-countable-exceptions-compact-closures.md),
so use the [fan tightness test](one-point-w-space-fan-test.md).
In the sequential case with $\alpha_4$ apply the
[closed point test](one-point-w-space-collectionwise-selection.md). $\blacksquare$
