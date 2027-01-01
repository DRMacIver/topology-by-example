/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.Kelleyfication
public import TopologyByExample.Theorems.SmallClasses

/-!
# Discrete Kelleyfications

The Kelleyfication is discrete exactly when all compact Hausdorff tests are
locally constant. Under the T₁ axiom this is equivalent to the finiteness
of every test image. In a Hausdorff space the test images are exactly
the compact subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.CondensedTopology.Kelleyfication

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The compact Hausdorff test for discreteness of the Kelleyfication. -/
theorem discrete_iff :
    DiscreteTopology (Kelleyfication X) ↔
      ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K],
        ∀ f : K → X, Continuous f → IsLocallyConstant f := by
  rw [discreteTopology_iff_forall_isOpen]
  exact ⟨fun h K _ _ _ f hf A ↦ isOpen_iff.mp (h (equiv X ⁻¹' A)) K f hf,
    fun h U ↦ isOpen_iff.mpr fun K _ _ _ f hf ↦ h K f hf ((equiv X).symm ⁻¹' U)⟩

/-- For T₁ targets the compact Hausdorff tests need only have finite image. -/
theorem discrete_iff_finite_range [T1Space X] :
    DiscreteTopology (Kelleyfication X) ↔
      ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K],
        ∀ f : K → X, Continuous f → (range f).Finite := by
  rw [discrete_iff]
  refine ⟨fun h K _ _ _ f hf ↦ (h K f hf).range_finite, ?_⟩
  intro h K _ _ _ f hf A
  rw [← isClosed_compl_iff, ← preimage_compl, ← preimage_inter_range]
  exact ((h K f hf).inter_of_right _).isClosed.preimage hf

/-- An anticompact T₁ space has discrete Kelleyfication. -/
instance [T1Space X] [AnticompactSpace X] : DiscreteTopology (Kelleyfication X) :=
  discrete_iff_finite_range.mpr fun _ _ _ _ _ hf ↦
    AnticompactSpace.finite_of_isCompact _ (isCompact_range hf)

/-- For anticompact spaces, including all finite spaces, the T₁ hypothesis is necessary. -/
theorem discrete_iff_t1 [AnticompactSpace X] :
    DiscreteTopology (Kelleyfication X) ↔ T1Space X :=
  ⟨fun _ ↦ t1Space_iff.mp inferInstance, fun _ ↦ inferInstance⟩

/-- For Hausdorff targets the discrete Kelleyfication test detects anticompactness. -/
theorem discrete_iff_anticompact [T2Space X] :
    DiscreteTopology (Kelleyfication X) ↔ AnticompactSpace X := by
  refine ⟨fun h ↦ ⟨fun A hA ↦ ?_⟩, fun _ ↦ inferInstance⟩
  have : CompactSpace A := isCompact_iff_compactSpace.mp hA
  rw [← Subtype.range_coe (s := A)]
  exact discrete_iff_finite_range.mp h A Subtype.val continuous_subtypeVal

end TopologyByExample.CondensedTopology.Kelleyfication
