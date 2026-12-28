/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsSlots

/-!
# Bounding the supports in a finite list of positions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

/-- An earlier bound on a support remains valid when increased. -/
theorem below_mono {b c : Ω} (h : b ≤ c) : PowBelow b ⊆ PowBelow c :=
  fun _ hx i hi ↦ hx i (h.trans hi)

variable {A K : Type} {T : Set A}

private theorem thin_aux (ht : ¬ T.Countable) (z : A → K → Cantor) (L : Finset K) :
    ∃ S ⊆ T, (¬ S.Countable) ∧ ∃ c : Ω, ∀ i ∈ L,
      (∀ t ∈ S, z t i ∈ PowBelow c) ∨
      ∀ b, {t ∈ S | z t i ∈ PowBelow b}.Countable := by
  classical
  induction L using Finset.induction_on with
  | empty => exact ⟨T, Subset.rfl, ht, ⊥, by simp⟩
  | @insert i L _ ih =>
    obtain ⟨S, hs, hu, c, hc⟩ := ih
    by_cases h : ∀ b, {t ∈ S | z t i ∈ PowBelow b}.Countable
    · refine ⟨S, hs, hu, c, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact Or.inr h
      exact hc _ hj
    push Not at h
    obtain ⟨b, hb⟩ := h
    refine ⟨{t ∈ S | z t i ∈ PowBelow b}, (fun _ h ↦ hs h.1), hb, max c b, fun j hj ↦ ?_⟩
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact Or.inl fun _ h ↦ below_mono (le_max_right _ _) h.2
    rcases hc j hj with h | h
    · exact Or.inl fun t ht ↦ below_mono (le_max_left _ _) (h t ht.1)
    right
    intro d
    apply (h d).mono
    rintro t ⟨⟨ht, -⟩, ht'⟩
    exact ⟨ht, ht'⟩

/-- After thinning, at any prescribed later bound all but countably
many lists have no supports strictly between the two bounds. -/
theorem thin_supports [Finite K] (ht : ¬ T.Countable) (z : A → K → Cantor) :
    ∃ S ⊆ T, (¬ S.Countable) ∧ ∃ c : Ω, ∀ b : Ω,
      {t ∈ S | ∃ i, z t i ∈ PowBelow b ∧ z t i ∉ PowBelow c}.Countable := by
  classical
  have := Fintype.ofFinite K
  obtain ⟨S, hs, hu, c, hc⟩ := thin_aux ht z Finset.univ
  refine ⟨S, hs, hu, c, fun b ↦ ?_⟩
  let E := fun i ↦ {t ∈ S | z t i ∈ PowBelow b ∧ z t i ∉ PowBelow c}
  have he (i : K) : (E i).Countable := by
    rcases hc i (Finset.mem_univ _) with h | h
    · exact countable_empty.mono fun t ht ↦ (ht.2.2 (h t ht.1)).elim
    apply (h b).mono
    rintro t ⟨ht, ht', -⟩
    exact ⟨ht, ht'⟩
  refine (countable_iUnion he).mono ?_
  rintro t ⟨ht, i, hi⟩
  exact mem_iUnion.mpr ⟨i, ht, hi⟩

end TopologyByExample.DelayedRows
