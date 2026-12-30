/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DensityPowers.Supported
public import TopologyByExample.Theorems.BooleanSierpinski.Boxes
public import TopologyByExample.Theorems.BooleanSierpinski.Tuples
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Hereditary separability with thick neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.DensityPowers

open BooleanTrace BooleanSierpinski

variable {X : Type} [TopologicalSpace X] {e : X → ℝ}

/-- Take a countable subset dense in the ordinary projection. It
suffices at each tuple whose image is a density point of the closure
of the projection. -/
theorem dense_away (hs : Supported e) (hi : Injective e) (ht : NullTuples (range e))
    (n : ℕ) (T : Set (Fin n → X)) :
    ∃ D ⊆ T, D.Countable ∧ Away fun t ↦ t ∈ T → t ∈ closure D := by
  let p := fun t : Fin n → X ↦ e ∘ t
  have hp : Injective p := fun _ _ h ↦ funext fun i ↦ hi (congrFun h i)
  obtain ⟨C, hc, hC, hden⟩ := exists_countable_dense_subset (p '' T)
  let D := p ⁻¹' C
  have hD : D ⊆ T := (preimage_mono hC).trans (preimage_image_eq _ hp).subset
  let W := (closure C)ᶜ
  have hw : MeasurableSet W := isClosed_closure.isOpen_compl.measurableSet
  obtain ⟨B, hb, ha⟩ := ht.away hi (fun x ↦ mem_range_self x) (ae_positive_mem hw)
  refine ⟨D, hD, hc.preimage hp, B, hb, fun t h hm hT ↦ ?_⟩
  refine _root_.mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨V, hv, hmem, hsub⟩ := hs.power hu hx
  have ho : IsOpen (univ.pi V) := isOpen_set_pi (toFinite _) fun i _ ↦ hv i
  have hhit : (univ.pi V ∩ C).Nonempty := by
    by_contra hn
    have hy : univ.pi V ⊆ W := fun _ hy hz ↦ hn (_root_.mem_closure_iff.mp hz _ ho hy)
    have hz : volume (univ.pi V \ W) = 0 := by rw [sdiff_eq_empty.mpr hy, measure_empty]
    exact ha t h hm (positive_box hz hmem) (hden (mem_image_of_mem p hT))
  obtain ⟨x, hx, hc'⟩ := hhit
  obtain ⟨z, _, rfl⟩ := hC hc'
  exact ⟨z, hsub _ (fun i ↦ subset_closure (hx i trivial)), hc'⟩

/-- If ordinary density suffices off slices and diagonals, all
finite powers admit countable dense subsets in every subspace. -/
theorem dense_subsets (h : ∀ n (T : Set (Fin n → X)),
    ∃ D ⊆ T, D.Countable ∧ Away fun t ↦ t ∈ T → t ∈ closure D)
    (n : ℕ) (T : Set (Fin n → X)) : ∃ D ⊆ T, D.Countable ∧ T ⊆ closure D := by
  induction n with
  | zero => exact ⟨T, Subset.rfl, to_countable _, subset_closure⟩
  | succ n ih =>
    obtain ⟨D, hd, hc, ha⟩ := h _ T
    obtain ⟨C, hC, he⟩ := ha.slices
    have : Countable C := hC.to_subtype
    choose E hs ht hh using fun b : Slice n C ↦ ih (sliceMap b ⁻¹' T)
    let F := ⋃ b : Slice n C, sliceMap b '' E b
    have hf : F ⊆ T := iUnion_subset fun b ↦ image_subset_iff.mpr (hs b)
    refine ⟨D ∪ F, union_subset hd hf, hc.union (countable_iUnion fun b ↦ (ht b).image _),
      fun t hm ↦ ?_⟩
    rcases he t with htop | ⟨b, z, rfl⟩
    · exact closure_mono subset_union_left (htop hm)
    have hp := image_closure_subset_closure_image (continuous_sliceMap b)
      (mem_image_of_mem _ (hh b hm))
    exact closure_mono ((subset_iUnion _ b).trans subset_union_right) hp

/-- Hereditary separability in every finite power. -/
theorem separable_power (hs : Supported e) (hi : Injective e) (ht : NullTuples (range e))
    (n : ℕ) : HereditarilySeparableSpace (Fin n → X) := by
  refine ⟨fun T ↦ ?_⟩
  obtain ⟨D, hd, hc, hh⟩ := dense_subsets (dense_away hs hi ht) n T
  refine ⟨⟨_, hc.preimage (Subtype.val_injective (p := (· ∈ T))), fun t ↦ ?_⟩⟩
  rw [closure_subtype, image_preimage_eq_of_subset
    (show D ⊆ range (Subtype.val : T → _) by simpa using hd)]
  exact hh t.property

end TopologyByExample.DensityPowers
