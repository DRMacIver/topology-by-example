/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MatveevSpace
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Tactic.Choose

/-!
# Countable samples avoiding a common marker

A family of at most continuum many nonempty open sets in the large cube
can be met on coordinates from a single set S of size at most continuum.
Use one cylinder per set. The subcube on S is separable by the
Hewitt–Marczewski–Pondiczery theorem. Extend a dense sequence there by
zero off S. Some copy of the marker for the entire boundary lies off S,
so no point in the sequence belongs to that marker.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.Matveev

/-- A common marker misses a countable set meeting all the prescribed opens. -/
public theorem sample {I : Type} (hi : #I ≤ 𝔠) (U : I → Set K)
    (ho : ∀ i, IsOpen (U i)) (hn : ∀ i, (U i).Nonempty) :
    ∃ (b : Set D) (g : ℕ → K), (∀ j, g j (univ, b) = false) ∧
      ∀ i, ∃ j, g j ∈ U i := by
  classical
  choose x hx using hn
  choose F W hw sub using fun i ↦ isOpen_pi_iff.mp (ho i) (x i) (hx i)
  let S : Set Label := ⋃ i, (F i : Set Label)
  have hs : #S ≤ 𝔠 := by
    apply (mk_iUnion_le _).trans
    exact mul_le_of_le aleph0_le_continuum hi
      (ciSup_le' fun i ↦ (lt_aleph0_of_finite _).le.trans aleph0_le_continuum)
  have hex : ∃ b : Set D, (univ, b) ∉ S := by
    by_contra! h
    let f : Set D → S := fun b ↦ ⟨(univ, b), h b⟩
    have hf : Function.Injective f := fun _ _ e ↦
      congrArg (fun p : S ↦ p.val.2) e
    have bad := (mk_le_of_injective hf).trans hs
    rw [mk_set, D, mk_real] at bad
    exact (cantor 𝔠).not_ge bad
  obtain ⟨b, hb⟩ := hex
  obtain ⟨e⟩ : Nonempty (S ↪ (ℕ → Bool)) := by
    apply (le_def _ _).mp
    simpa only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0] using hs
  have : SeparableSpace (S → Bool) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨d, hd⟩ := exists_dense_seq (S → Bool)
  let put (z : S → Bool) (l : Label) := if hl : l ∈ S then z ⟨l, hl⟩ else false
  have cont : Continuous put := by
    apply continuous_pi
    intro l
    by_cases hl : l ∈ S
    · simpa only [put, dite_eq_left hl] using (continuous_apply (⟨l, hl⟩ : S) :
        Continuous (fun z : S → Bool ↦ z ⟨l, hl⟩))
    simp only [put, dite_eq_right hl]
    exact continuous_const
  refine ⟨b, fun j ↦ put (d j), fun j ↦ dite_eq_right hb, fun i ↦ ?_⟩
  have hmem : (fun l : S ↦ x i l.val) ∈ put ⁻¹' U i := by
    apply sub i
    intro l hl
    have hl' : l ∈ S := mem_iUnion.mpr ⟨i, hl⟩
    simpa only [put, dite_eq_left hl'] using (hw i l hl).2
  obtain ⟨_, hz, j, rfl⟩ := dense_iff_inter_open.mp hd _ ((ho i).preimage cont) ⟨_, hmem⟩
  exact ⟨j, hz⟩

end TopologyByExample.OpenProblems.Resolved.Matveev
