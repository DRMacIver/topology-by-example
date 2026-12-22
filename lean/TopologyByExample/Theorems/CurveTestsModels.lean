/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveTests

/-!
# Monotone models for compact curve tests

The intermediate space in the test can be taken compact metrizable locally connected
and a monotone image of the domain. Finite generation on the domain excludes
arbitrarily small circles in this model. If the domain is a Peano continuum on
which all circle maps lift, every map to a space passing the test contracts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.CurveTests

universe u

variable {X A : Type u} [TopologicalSpace X] [TopologicalSpace A] [CompactSpace A] [T2Space A]

/-- For both concrete hypotheses the first-countable tests even have exact
factorisations with a compact Hausdorff model and an injective second map. -/
theorem injective_model [FirstCountableTopology A]
    (h : (WeakHausdorffSpace X ∧ DimAtMostOneSpace X) ∨
      (UniqueSequentialLimitsSpace X ∧ HasCountableDispersionSet X)) (f : C(A, X)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : T2Space Y)
      (_ : DimAtMostOneSpace Y) (g : C(A, Y)) (i : C(Y, X)), Injective i ∧ i.comp g = f := by
  rcases h with ⟨hw, hd⟩ | ⟨hu, hc⟩
  · have : T2Space (range f) := CompactTests.t2_range_of_weakHausdorff f.continuous
    have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range f.continuous)
    have : DimAtMostOneSpace (range f) := ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding
      (WeakHausdorffSpace.isClosed_range f.continuous).isClosedEmbedding_subtypeVal hd.out⟩
    exact ⟨range f, inferInstance, inferInstance, inferInstance, inferInstance,
      ⟨_, f.continuous.rangeFactorization⟩, ContinuousMap.subtypeVal _, Subtype.val_injective, rfl⟩
  exact DispersionCompact.factor f

variable [SecondCountableTopology A] [LocallyConnectedSpace A]

/-- A test through arbitrary Hausdorff spaces of dimension at most one can use
monotone models, locally without circles for finitely generated fundamental groups. -/
theorem Factors.monotone (h : Factors Curve X) (f : C(A, X)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : T2Space Y)
      (_ : SecondCountableTopology Y) (_ : LocallyConnectedSpace Y)
      (_ : DimAtMostOneSpace Y) (p : C(A, Y)) (q : C(Y, X)),
      Surjective p ∧ (∀ y, IsPreconnected (p ⁻¹' {y})) ∧ f.Homotopic (q.comp p) ∧
        (FinitelyGeneratedFundamentalGroupSpace A → ∀ y : Y, ∃ U ∈ 𝓝 y, NoSimpleClosedCurve U) := by
  obtain ⟨B, s, ⟨hb, hd⟩, g, i, hf⟩ := h f
  obtain ⟨Y, r, hy, p, q, hp, hc, hl, hq⟩ := MonotoneLight.factorization g
  have : CompactSpace Y := hp.compactSpace p.continuous
  have : SecondCountableTopology Y := secondCountable_of_compact_surjection p.continuous hp
  have : LocallyConnectedSpace Y :=
    (IsQuotientMap.of_surjective_continuous hp p.continuous).isCoinducing.locallyConnectedSpace
  have : DimAtMostOneSpace Y := ⟨MonotoneLight.coveringDimLe_of_light q hl hd.out⟩
  refine ⟨Y, r, inferInstance, hy, inferInstance, inferInstance, inferInstance,
    p, i.comp q, hp, hc, ?_, ?_⟩
  · rw [← hq] at hf
    exact hf
  · intro hfg
    let := metrizableSpaceMetric A
    have : LocallyPathConnectedSpace A :=
      locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
    exact PolishSpaces.monotone_locally_no_circle p hp hc

/-- The real argument condition on a Peano domain makes every map into a
space passing the curve test nullhomotopic. -/
theorem Factors.nullhomotopic (h : Factors Curve X) [ConnectedSpace A]
    (hl : ∀ r : C(A, Circle), ∃ g : C(A, ℝ), ∀ a, Circle.exp (g a) = r a) (f : C(A, X)) :
    f.Nullhomotopic := by
  obtain ⟨Y, s, ⟨hy, hd⟩, g, i, hf⟩ := h f
  have : WeakHausdorffSpace Y := ⟨fun _ _ _ _ _ hg ↦ (isCompact_range hg).isClosed⟩
  obtain ⟨x, hx⟩ := (MonotoneLight.nullhomotopic hl g).comp_right i
  exact ⟨x, hf.trans hx⟩

end TopologyByExample.CurveTests
