/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.OpenProblems.CondensedTopology.Baire

/-!
# Completely regular tests for subsets of compact Hausdorff spaces

Continuous maps from completely regular spaces into a compact Hausdorff space
extend over the Stone–Čech compactification. The unit induces the original topology
and has dense range, so the Baire property pulls back along the unit.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.CondensedTopology

/-- A dense inducing map pulls back residual sets to residual sets. -/
theorem tendsto_residual_of_isDenseInducing {Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] {i : Y → Z} (hi : IsDenseInducing i) :
    Tendsto i (residual Y) (residual Z) := by
  apply le_countableGenerate_iff_of_countableInterFilter.mpr
  rintro U ⟨ho, hd⟩
  refine residual_of_dense_open (ho.preimage hi.continuous) (hi.dense_image.mp ?_)
  rw [image_preimage_eq_inter_range]
  exact hd.inter_of_isOpen_left hi.dense ho

/-- The Baire property is preserved on pulling back along a dense inducing map. -/
theorem baireMeasurableSet_preimage_of_isDenseInducing {Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] {i : Y → Z} (hi : IsDenseInducing i) {s : Set Z}
    (hs : BaireMeasurableSet s) : BaireMeasurableSet (i ⁻¹' s) := by
  obtain ⟨U, ho, he⟩ := hs.residualEq_isOpen
  exact BaireMeasurableSet.iff_residualEq_isOpen.mpr
    ⟨i ⁻¹' U, ho.preimage hi.continuous, he.filter_mono (tendsto_residual_of_isDenseInducing hi)⟩

/-- For a compact Hausdorff target, passing the compact Hausdorff tests suffices to
pass every completely regular test. -/
theorem IsCompactHausdorffUniversallyBaire.bairePreimagesFrom {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] {A : Set X} (hA : IsCompactHausdorffUniversallyBaire A)
    (Y : Type) [TopologicalSpace Y] [CompletelyRegularSpace Y] : BairePreimagesFrom Y A := by
  intro f hf
  rw [← stoneCechExtend_extends hf, preimage_comp]
  exact baireMeasurableSet_preimage_of_isDenseInducing isDenseInducing_stoneCechUnit
    (hA (StoneCech Y) _ (continuous_stoneCechExtend hf))

end TopologyByExample.OpenProblems.CondensedTopology
