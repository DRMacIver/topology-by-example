/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleNovak
import Mathlib.Tactic.TypeStar

/-!
# The countable tightness modification of Novák's space

Declare a set closed if it contains the old closure of each of its countable subsets.
This refines the topology while leaving closures of countable sets unchanged. Applied
to Novák's space it gives a countably tight, countably compact, anticompact Hausdorff
space. Doubling one of its nonprincipal points destroys Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A copy of a space in which one tests closedness on countable subsets. -/
def CountableModification (X : Type*) := X

namespace CountableModification

variable {X : Type*}

/-- The bijection changing only the topology. -/
def of : X ≃ CountableModification X := Equiv.refl _

variable [TopologicalSpace X]

instance : TopologicalSpace (CountableModification X) where
  IsOpen U := ∀ C : Set X, C.Countable → C ⊆ of ⁻¹' Uᶜ → closure C ⊆ of ⁻¹' Uᶜ
  isOpen_univ C _ h := by
    simp only [compl_univ, preimage_empty, subset_empty_iff] at h
    simp [h]
  isOpen_inter U V hu hv C hc h := by
    rw [compl_inter, preimage_union] at h ⊢
    have hs : C ⊆ (C ∩ of ⁻¹' Uᶜ) ∪ (C ∩ of ⁻¹' Vᶜ) := fun _ hx ↦
      (h hx).imp (fun hy ↦ ⟨hx, hy⟩) (fun hy ↦ ⟨hx, hy⟩)
    refine (closure_mono hs).trans ?_
    rw [closure_union]
    exact union_subset_union (hu _ (hc.mono inter_subset_left) inter_subset_right)
      (hv _ (hc.mono inter_subset_left) inter_subset_right)
  isOpen_sUnion S hS C hc h x hx := by
    rintro ⟨U, hu, hxU⟩
    exact hS U hu C hc (h.trans (preimage_mono
      (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))) hx hxU

/-- A set is closed exactly when it contains the original closure of each countable subset. -/
theorem isClosed_iff {A : Set (CountableModification X)} :
    IsClosed A ↔ ∀ C : Set X, C.Countable → C ⊆ of ⁻¹' A → closure C ⊆ of ⁻¹' A := by
  rw [← isOpen_compl_iff]
  change (∀ C : Set X, C.Countable → C ⊆ of ⁻¹' Aᶜᶜ → closure C ⊆ of ⁻¹' Aᶜᶜ) ↔ _
  rw [compl_compl]

/-- The closure in the new topology is the union of the original closures of countable
subsets. -/
theorem mem_closure_iff {x : X} {A : Set (CountableModification X)} :
    of x ∈ closure A ↔ ∃ C ⊆ of ⁻¹' A, C.Countable ∧ x ∈ closure C := by
  constructor
  · let H := {y : CountableModification X | ∃ C ⊆ of ⁻¹' A, C.Countable ∧ of.symm y ∈ closure C}
    have hA : A ⊆ H := by
      intro y hy
      refine ⟨{of.symm y}, singleton_subset_iff.mpr ?_, countable_singleton _,
        subset_closure (mem_singleton _)⟩
      simpa using hy
    have hH : IsClosed H := by
      rw [isClosed_iff]
      intro B hb hs
      have : Countable B := hb.to_subtype
      have hex : ∀ b : B, ∃ C ⊆ of ⁻¹' A, C.Countable ∧ b.val ∈ closure C := by
        intro b
        simpa [H] using hs b.property
      choose C hc hcnt hcl using hex
      intro y hy
      change ∃ C ⊆ of ⁻¹' A, C.Countable ∧ of.symm (of y) ∈ closure C
      rw [Equiv.symm_apply_apply]
      refine ⟨⋃ b, C b, iUnion_subset hc, countable_iUnion hcnt, ?_⟩
      exact closure_minimal (fun z hz ↦ closure_mono (subset_iUnion C ⟨z, hz⟩)
        (hcl ⟨z, hz⟩)) isClosed_closure hy
    exact fun hx ↦ by simpa [H] using closure_minimal hA hH hx
  · rintro ⟨C, hs, hc, hx⟩
    exact isClosed_iff.mp isClosed_closure C hc (hs.trans (preimage_mono subset_closure)) hx

/-- Forgetting the modification is continuous. -/
theorem continuous_symm : Continuous (of.symm : CountableModification X → X) := by
  rw [continuous_iff_isClosed]
  intro A ha
  rw [isClosed_iff]
  intro C _ hs
  exact closure_minimal (show C ⊆ A from hs) ha

/-- Closures of countable sets are unchanged. -/
theorem mem_closure_countable {C : Set X} (hc : C.Countable) {x : X} :
    of x ∈ closure (of '' C) ↔ x ∈ closure C := by
  rw [mem_closure_iff, preimage_image_eq _ of.injective]
  exact ⟨fun ⟨_, hs, _, hx⟩ ↦ closure_mono hs hx, fun hx ↦ ⟨C, subset_refl _, hc, hx⟩⟩

/-- The modification has countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace (CountableModification X) := by
  refine ⟨fun A y hy ↦ ?_⟩
  obtain ⟨x, rfl⟩ := of.surjective y
  obtain ⟨C, hs, hc, hx⟩ := mem_closure_iff.mp hy
  exact ⟨of '' C, image_subset_iff.mpr hs, hc.image _, (mem_closure_countable hc).mpr hx⟩

/-- Hausdorffness is preserved by refinement. -/
instance t2Space [T2Space X] : T2Space (CountableModification X) :=
  T2Space.of_injective_continuous of.symm.injective continuous_symm

/-- Compact subsets remain compact in the original topology. -/
theorem anticompactSpace [AnticompactSpace X] : AnticompactSpace (CountableModification X) where
  finite_of_isCompact _ hk :=
    (AnticompactSpace.finite_of_isCompact _ (hk.image continuous_symm)).of_finite_image
      of.symm.injective.injOn

/-- Each sequence retains its cluster points, since each tail has countable range. -/
theorem mapClusterPt_iff {u : ℕ → X} {x : X} :
    MapClusterPt (of x) atTop (of ∘ u) ↔ MapClusterPt x atTop u := by
  rw [mapClusterPt_atTop_iff_forall_mem_closure, mapClusterPt_atTop_iff_forall_mem_closure]
  exact forall_congr' fun i ↦ by
    simpa only [image_image, Function.comp_def] using
      mem_closure_countable (x := x) ((Ici i).to_countable.image u)

/-- Countable compactness is preserved. -/
theorem countablyCompactSpace [CountablyCompactSpace X] :
    CountablyCompactSpace (CountableModification X) := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (of.symm ∘ u) (by simp)
  refine ⟨of x, trivial, ?_⟩
  simpa [Function.comp_def] using mapClusterPt_iff.mpr hx

end CountableModification

namespace TightNovak

/-- The countable tightness modification of Novák's space. -/
abbrev Space := CountableModification NovakSpace.Carrier

/-- The principal points are still present. -/
theorem nonempty : Nonempty Space :=
  ⟨CountableModification.of (⟨pure 0, Or.inl (mem_range_self 0)⟩ : NovakSpace.Carrier)⟩

/-- The space still contains all the natural numbers. -/
theorem not_finite : ¬Finite Space := by
  let f : ℕ → NovakSpace.Carrier := fun n ↦ ⟨pure n, Or.inl (mem_range_self n)⟩
  have hf : Function.Injective f := fun _ _ h ↦ Ultrafilter.pure_injective (congrArg Subtype.val h)
  exact not_finite_iff_infinite.mpr
    (Infinite.of_injective _ (CountableModification.of.injective.comp hf))

/-- The finer topology is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- Countable tightness holds by construction. -/
theorem countablyTightSpace : CountablyTightSpace Space :=
  CountableModification.countablyTightSpace

/-- Every countably infinite set retains its accumulation points. -/
theorem countablyCompactSpace : CountablyCompactSpace Space :=
  CountableModification.countablyCompactSpace

/-- Compact subsets are finite in the original topology. -/
theorem anticompactSpace : AnticompactSpace Space :=
  have := NovakSpace.anticompactSpace
  CountableModification.anticompactSpace

end TightNovak

namespace DoubleTightNovak

/-- The nonprincipal point used in doubled Novák's space, now in the finer topology. -/
noncomputable def point : TightNovak.Space := CountableModification.of DoubleNovak.point

/-- The principal points are countable and dense, so the chosen point remains nonisolated. -/
theorem point_neBot : (𝓝[≠] point).NeBot := by
  let f : ℕ → NovakSpace.Carrier := fun n ↦ ⟨pure n, Or.inl (mem_range_self n)⟩
  have hn : DoubleNovak.point.val ∉ NovakAccumulation.principals :=
    (NovakSpace.meets_accumulation ⟨NovakAccumulation.principals,
      NovakAccumulation.principals_countable,
      NovakAccumulation.principals_infinite⟩).choose_spec.2.2
  have hx : DoubleNovak.point ∈ closure (range f) := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
    exact denseRange_pure DoubleNovak.point.val
  rw [← mem_closure_iff_nhdsWithin_neBot]
  refine closure_mono ?_
    ((CountableModification.mem_closure_countable (countable_range f)).mpr hx)
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩ he
  exact hn ⟨n, congrArg Subtype.val (CountableModification.of.injective he)⟩

/-- The modified space with a nonprincipal point doubled. -/
abbrev Space := WithOrigins TightNovak.Space point Bool

/-- The two origins witness nonemptiness. -/
theorem nonempty : Nonempty Space := inferInstance

/-- Each sheet is infinite. -/
theorem not_finite : ¬Finite Space := fun _ ↦
  TightNovak.not_finite (Finite.of_injective (WithOrigins.chart false : TightNovak.Space → Space)
    (WithOrigins.chart_injective false))

/-- All points are closed. -/
theorem t1Space : T1Space Space := inferInstance

/-- The two origins have no disjoint neighbourhoods. -/
theorem not_t2Space : ¬T2Space Space :=
  have := point_neBot
  WithOrigins.not_t2Space

/-- Countable tightness holds on each open sheet. -/
theorem countablyTightSpace : CountablyTightSpace Space :=
  have := TightNovak.countablyTightSpace
  WithOrigins.countablyTightSpace

/-- There are two countably compact sheets. -/
theorem countablyCompactSpace : CountablyCompactSpace Space :=
  have := TightNovak.countablyCompactSpace
  WithOrigins.countablyCompactSpace

/-- Compact subsets project onto finite sets. -/
theorem anticompactSpace : AnticompactSpace Space :=
  have := TightNovak.anticompactSpace
  WithOrigins.anticompactSpace

end DoubleTightNovak

end TopologyByExample
