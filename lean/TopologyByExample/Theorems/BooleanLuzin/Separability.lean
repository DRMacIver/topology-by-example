/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanLuzin.Selection
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Hereditary separability from ordinary open sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

open BooleanTrace LuzinPair

variable {A Y : Type} [TopologicalSpace A] [TopologicalSpace Y]

/-- Density of the projected subset suffices away from the boundary
of its ordinary closure. -/
theorem HasOpenShadows.mem_closure {e : Y → A} (h : HasOpenShadows e)
    {D : Set Y} {x : Y} (hx : e x ∈ interior (closure (e '' D))) : x ∈ closure D := by
  refine _root_.mem_closure_iff.mpr fun U hu hxu ↦ ?_
  obtain ⟨V, hv, hm, hs⟩ := h U hu x hxu
  obtain ⟨a, ha, hv'⟩ := _root_.mem_closure_iff.mp hm _ isOpen_interior hx
  obtain ⟨_, hb, y, hy, rfl⟩ := _root_.mem_closure_iff.mp (interior_subset ha) V hv hv'
  exact ⟨y, hs hb, hy⟩

private theorem dense_off [SecondCountableTopology A] {e : Y → A} {x : OmegaOne → A}
    (hx : TailGeneric x) (he : Injective e) (hs : range e ⊆ range x) (h : HasOpenShadows e)
    (n : ℕ) (T : Set (Fin n → Y)) :
    ∃ D : Set (Fin n → Y), D.Countable ∧ D ⊆ T ∧ Away fun t ↦ t ∈ T → t ∈ closure D := by
  let f := fun t : Fin n → Y ↦ e ∘ t
  have hi : Injective f := fun _ _ h ↦ funext fun i ↦ he (congrFun h i)
  obtain ⟨C, hc, hsub, hm⟩ := exists_countable_dense_subset (f '' T)
  have hD : f ⁻¹' C ⊆ T := (preimage_mono hsub).trans (preimage_image_eq _ hi).subset
  have hr := coborder_mem_residual
    (isClosed_closure (s := C)).isOpen_compl.isLocallyClosed
  obtain ⟨B, hb, hy⟩ := away_of_generic hx he hs hr
  refine ⟨_, hc.preimage hi, hD, B, hb, fun t ht ha hT ↦ (h.power n).mem_closure ?_⟩
  have hmem := hy t ht ha
  rw [coborder_eq_union_closure_compl, closure_compl, compl_compl] at hmem
  change f t ∈ interior (closure (f '' (f ⁻¹' C)))
  rw [image_preimage_eq_of_subset (hsub.trans (image_subset_range _ _))]
  exact hmem.resolve_left (not_not.mpr (hm (mem_image_of_mem f hT)))

/-- Hereditary separability in every finite power. Points on the
exceptional slices are handled by induction with the same projection. -/
theorem hereditarilySeparable_power [SecondCountableTopology A] {e : Y → A}
    {x : OmegaOne → A} (hx : TailGeneric x) (he : Injective e) (hs : range e ⊆ range x)
    (h : HasOpenShadows e) (n : ℕ) : HereditarilySeparableSpace (Fin n → Y) := by
  classical
  induction n with
  | zero =>
    exact ⟨fun _ ↦ inferInstance⟩
  | succ n ih =>
    refine ⟨fun T ↦ ?_⟩
    obtain ⟨D, hd, hsD, ha⟩ := dense_off hx he hs h _ T
    obtain ⟨C, hc, hm⟩ := ha.slices
    have : Countable C := hc.to_subtype
    have aux (b : Slice n C) := by
      have := ih.out (sliceMap b ⁻¹' T)
      exact exists_countable_dense_subset (sliceMap b ⁻¹' T)
    choose E hE hsub he' using aux
    let F := D ∪ ⋃ b : Slice n C, sliceMap b '' E b
    have hF : F.Countable := hd.union (countable_iUnion fun b ↦ (hE b).image _)
    have hFT : F ⊆ T :=
      union_subset hsD (iUnion_subset fun b ↦ image_subset_iff.mpr (hsub b))
    refine ⟨⟨_, hF.preimage (Subtype.val_injective (p := (· ∈ T))), fun t ↦ ?_⟩⟩
    rw [closure_subtype, image_preimage_eq_of_subset
      (show F ⊆ range (Subtype.val : T → _) by simpa using hFT)]
    rcases hm t.val with htop | ⟨b, z, hz⟩
    · exact closure_mono subset_union_left (htop t.property)
    have h₁ : z ∈ closure (E b) := he' b (show sliceMap b z ∈ T by rw [hz]; exact t.property)
    have h₂ : sliceMap b z ∈ closure (sliceMap b '' E b) :=
      image_closure_subset_closure_image (continuous_sliceMap b) (mem_image_of_mem _ h₁)
    rw [hz] at h₂
    exact closure_mono ((subset_iUnion _ b).trans subset_union_right) h₂

end TopologyByExample.BooleanLuzin
