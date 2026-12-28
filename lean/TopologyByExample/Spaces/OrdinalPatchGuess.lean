/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchPatterns
public import TopologyByExample.Theorems.DiamondLadders

/-!
# Guessing eligible stages

Diamond supplies a stage where the ladder can be chosen in a prescribed
uncountable set while infinitely many coordinates eventually fix it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Order Filter
open scoped Cardinal

/-- A sequence of guesses supplies an eligible stage for every uncountable
set, where the guessed set is contained in that set. -/
def Guesses (F : Rows) (D : OmegaOne → Set OmegaOne) : Prop :=
  ∀ A : Set OmegaOne, ¬A.Countable → ∃ a, Possible F a (D a) ∧ D a ⊆ A

/-- Match the indexing order of diamond with the topological ordinal. -/
def indexIso : OrdinalCombinatorics.OmegaOne ≃o OmegaOne := by
  unfold OrdinalCombinatorics.OmegaOne RudinDowker.Index
  rw [Nat.cast_zero, zero_add]
  exact OrderIso.refl _

/-- Transport the guesses to the ordinal space. -/
def candidates (d : OrdinalCombinatorics.DiamondSequence) (a : OmegaOne) : Set OmegaOne :=
  indexIso '' d.guess (indexIso.symm a)

theorem good_stage (d : OrdinalCombinatorics.DiamondSequence) (A : Set OmegaOne)
    (g : OmegaOne → OmegaOne) :
    ∃ a, candidates d a = A ∩ Iio a ∧ (∀ b < a, g b < a) ∧ ⊥ < a := by
  let e := indexIso
  have hcf : Order.cof OrdinalCombinatorics.OmegaOne ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hC : IsClub {a : OrdinalCombinatorics.OmegaOne | ∀ b < a, e.symm (g (e b)) < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (e.symm (g (e b))))
  obtain ⟨a, ha, hCa, hpos⟩ := d.stationary (e ⁻¹' A)
    (hC.inter hcf (isClub_Ioi (e.symm ⊥)))
  change d.guess a = e ⁻¹' A ∩ Iio a at ha
  refine ⟨e a, ?_, ?_, e.symm_apply_lt.mp hpos⟩
  · change e '' d.guess (e.symm (e a)) = _
    rw [e.symm_apply_apply, ha, image_inter e.injective, image_preimage_eq _ e.surjective,
      e.image_Iio]
  intro b hb
  have h := hCa _ (e.symm_apply_lt.mpr hb)
  rw [e.apply_symm_apply] at h
  exact e.symm_apply_lt.mp h

theorem diamond_guesses (d : OrdinalCombinatorics.DiamondSequence) (F : Rows) :
    Guesses F (candidates d) := by
  intro A hA
  obtain ⟨I, hi, hI⟩ := patterns F hA
  let B (n : ℕ) := {b ∈ A | ∀ i ∈ I, i ≤ n → (F b).val i = b}
  have hex (n : ℕ) (b : OmegaOne) : ∃ c ∈ B n, b < c := unbounded (hI n) b
  choose f hf using hex
  have hbound (b) : ∃ u, ∀ n, f n b ≤ u := by
    obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ f n b)
    exact ⟨u, fun n ↦ hu (mem_range_self n)⟩
  choose g hg using hbound
  obtain ⟨a, ha, hCa, hpos⟩ := good_stage d A g
  have hco (n) (b) (hb : b < a) : ∃ c ∈ B n, b < c ∧ c < a :=
    ⟨_, (hf n b).1, (hf n b).2, (hg b n).trans_lt (hCa b hb)⟩
  obtain ⟨L, hL⟩ := cofinal_ladder a hpos B hco
  refine ⟨a, ?_⟩
  rw [ha]
  refine ⟨⟨L, ?_, I, hi, fun i h ↦ ?_⟩, inter_subset_left⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨(hL n).1, L.below n⟩
  exact (eventually_ge_atTop i).mono fun n hn ↦ (hL n).2 i h hn

end TopologyByExample.OrdinalPatches.Construction
