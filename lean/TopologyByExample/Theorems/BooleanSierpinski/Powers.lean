/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Selection
public import TopologyByExample.Theorems.BooleanSierpinski.Null

/-!
# The countable chain condition in finite powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

variable {S : Set ℝ} {n : ℕ}

/-- Every nonempty open set in a finite power projects to a set of
positive outer measure. -/
theorem positive_open_power (hf : volume S ≠ ∞) {W : Set (Fin n → Space S)} (ho : IsOpen W)
    (hn : W.Nonempty) : volume ((fun t ↦ project ∘ t) '' W) ≠ 0 := by
  obtain ⟨t, ht⟩ := hn
  obtain ⟨V, hv, hs⟩ := isOpen_pi_iff'.mp ho t ht
  have hsub : univ.pi (fun i ↦ project '' V i) ⊆ (fun t ↦ project ∘ t) '' W := by
    intro u hu
    choose y hy he using fun i ↦ hu i trivial
    exact ⟨y, hs fun i _ ↦ hy i, funext he⟩
  intro hz
  have ht := measure_mono_null hsub hz
  rw [volume_pi_pi] at ht
  exact (Finset.prod_ne_zero_iff.mpr fun i _ ↦ positive_open hf (hv i).1 ⟨_, (hv i).2⟩) ht

/-- Every finite power satisfies the countable chain condition, with
no assumption on the null intersections of the underlying set. -/
theorem ccc_power (hf : volume S ≠ ∞) (n : ℕ) (A : Set (Set (Fin n → Space S)))
    (ho : ∀ U ∈ A, IsOpen U ∧ U.Nonempty) (hd : A.PairwiseDisjoint id) : A.Countable := by
  obtain ⟨F, ha⟩ := ae_selection hf n (fun _ (i : A) ↦ i.val) (fun _ i ↦ (ho _ i.property).1)
  apply ((countable_iUnion fun n ↦ (F n).countable_toSet).image Subtype.val).mono
  intro W hw
  obtain ⟨_, ⟨t, ht, rfl⟩, h⟩ := Measure.exists_mem_of_measure_ne_zero_of_ae
    (positive_open_power hf (ho _ hw).1 (ho _ hw).2) (ae_restrict_of_ae ha)
  obtain ⟨k, i, hi, hm⟩ := (h t rfl fun _ ↦ ⟨⟨W, hw⟩, ht⟩).exists
  exact ⟨i, mem_iUnion.mpr ⟨k, hi⟩, (hd.eq i.property hw (not_disjoint_iff.mpr ⟨_, hm, ht⟩))⟩

/-- In particular the refinement itself satisfies the countable chain condition. -/
theorem ccc (hf : volume S ≠ ∞) (A : Set (Set (Space S)))
    (ho : ∀ U ∈ A, IsOpen U ∧ U.Nonempty) (hd : A.PairwiseDisjoint id) : A.Countable := by
  let g := fun t : Fin 1 → Space S ↦ t 0
  have hs : Surjective g := fun x ↦ ⟨fun _ ↦ x, rfl⟩
  apply countable_of_injective_of_countable_image hs.preimage_injective.injOn
  apply ccc_power hf
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨(ho _ hu).1.preimage (show Continuous g from continuous_apply 0),
      (ho _ hu).2.preimage hs⟩
  rintro _ ⟨U, hu, rfl⟩ _ ⟨V, hv, rfl⟩ h
  exact Disjoint.preimage g (hd hu hv (fun e ↦ h (e ▸ rfl)))

end TopologyByExample.BooleanSierpinski
