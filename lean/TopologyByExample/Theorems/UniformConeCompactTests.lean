/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.DowkerTransfers
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import TopologyByExample.Theorems.LocallyCompactCoherentProduct
import TopologyByExample.Theorems.LeafBundle013
import TopologyByExample.Theorems.K2Products
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Compact tests on uniform cones

Use compact tests on the open cylinder, then a convergent sequence
to detect any failure of openness at the apex. The height-one
copy also reflects pseudoradiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter OnePoint

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compact generation by Hausdorff probes passes to closed subspaces. -/
theorem CompactTests.generated_closed {i : X → Y} (hi : IsClosedEmbedding i)
    [CompactlyGeneratedSpace Y] : CompactlyGeneratedSpace X := by
  refine compactlyGeneratedSpace_of_isClosed fun A ha ↦ ?_
  rw [← hi.injective.preimage_image A]
  apply IsClosed.preimage hi.continuous
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
  let S := f ⁻¹' range i
  have hc : IsClosed S := hi.isClosed_range.preimage hf
  have : CompactSpace S := isCompact_iff_compactSpace.mp hc.isCompact
  let g : S → X := fun x ↦ hi.isEmbedding.toHomeomorph.symm ⟨f x.val, x.property⟩
  have he (x : S) : i (g x) = f x.val :=
    congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)
  have hg : Continuous g := hi.isInducing.continuous_iff.mpr (by
    change Continuous fun x : S ↦ i (g x)
    simp_rw [he]
    exact hf.comp continuous_subtypeVal)
  convert hc.isClosedEmbedding_subtypeVal.isClosedMap _ (ha S g hg) using 1
  ext x
  constructor
  · rintro ⟨z, hz, hzx⟩
    let w : S := ⟨x, z, hzx⟩
    exact ⟨w, show g w ∈ A by rw [hi.injective ((he w).trans hzx.symm)]; exact hz, rfl⟩
  rintro ⟨w, hw, rfl⟩
  exact ⟨g w, hw, he w⟩

namespace UniformCone

private theorem open_of_tests {U : Set (UniformCone X)} (ho : IsOpen (of ⁻¹' U))
    (h : ∀ (K : Type u) [TopologicalSpace K], [CompactSpace K] → [T2Space K] →
      ∀ (f : K → UniformCone X), Continuous f → IsOpen (f ⁻¹' U)) : IsOpen U := by
  refine (isOpen_iff U).mpr ⟨ho, fun ha ↦ ?_⟩
  by_contra hn
  push Not at hn
  choose p hp hm using fun n : ℕ ↦ hn (1 / ((n : ℝ) + 1)) (by positivity)
  have ht : Tendsto (fun n ↦ of (p n)) atTop (𝓝 apex) := by
    refine tendsto_def.mpr fun V hv ↦ ?_
    obtain ⟨ε, he, hs⟩ := exists_strip_subset hv
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds he)]
      with n hne
    exact hs ((hp n).trans hne)
  let g : ULift.{u} (OnePoint ℕ) → UniformCone X :=
    (continuousMapMkNat (fun n ↦ of (p n)) apex ht) ∘ ULift.down
  have ht' : Tendsto (@OnePoint.some ℕ) atTop (𝓝 ∞) := by
    rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
    exact tendsto_coe_infty
  have he := ((continuous_uliftUp.tendsto ∞).comp ht').eventually
    ((h _ g (by fun_prop)).mem_nhds (show ULift.up ∞ ∈ g ⁻¹' U from ha))
  obtain ⟨n, hn⟩ := he.exists
  exact hm n hn

/-- A uniform cone is compactly coherent exactly when its base is. -/
theorem compactlyCoherent_iff :
    CompactlyCoherentSpace (UniformCone X) ↔ CompactlyCoherentSpace X := by
  refine ⟨fun _ ↦ CompactTests.coherent_closed isClosedEmbedding_base, fun h ↦ ?_⟩
  have : LocallyCompactSpace ConeHeight := isLocallyClosed_Ioc.locallyCompactSpace
  have : CompactlyCoherentSpace (X × ConeHeight) := CompactTests.coherent_prod_right
  apply CompactlyCoherentSpace.of_isOpen_forall_compactSpace
  intro U hu
  refine open_of_tests ((CompactlyCoherentSpace.isOpen_iff_forall_compactSpace _).mpr ?_)
    (fun K _ _ _ ↦ hu K)
  exact fun K _ _ f hf ↦ hu K (of ∘ f) (continuous_of.comp hf)

/-- The compact Hausdorff probe test also passes both ways. -/
theorem compactlyGenerated_iff :
    CompactlyGeneratedSpace (UniformCone X) ↔ CompactlyGeneratedSpace X := by
  refine ⟨fun _ ↦ CompactTests.generated_closed isClosedEmbedding_base, fun h ↦ ?_⟩
  have : LocallyCompactSpace ConeHeight := isLocallyClosed_Ioc.locallyCompactSpace
  have : LocallyCompactSpace (ULift.{u} ConeHeight) :=
    _root_.Homeomorph.ulift.isOpenEmbedding.locallyCompactSpace
  have : CompactlyGeneratedSpace (X × ULift.{u} ConeHeight) := compactlyGenerated_prod_lch_right
  have : CompactlyGeneratedSpace (X × ConeHeight) :=
    (Homeomorph.compactlyGenerated_iff
      ((_root_.Homeomorph.refl X).prodCongr _root_.Homeomorph.ulift)).mp inferInstance
  refine compactlyGeneratedSpace_of_isOpen fun U hu ↦ open_of_tests ?_ hu
  exact CompactlyGeneratedSpace.isOpen' fun K _ _ _ f hf ↦ hu K (of ∘ f) (continuous_of.comp hf)

/-- Pseudoradiality descends to the copy at height one. -/
theorem pseudo [RadialMore.Pseudo (UniformCone X)] : RadialMore.Pseudo X :=
  RadialMore.Pseudo.of_closedEmbedding isClosedEmbedding_base

end UniformCone
end TopologyByExample
