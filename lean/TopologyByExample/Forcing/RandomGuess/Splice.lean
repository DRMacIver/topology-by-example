/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Stage
import Mathlib.Data.Set.Finite.List

/-!
# Splicing small relations along a level

Wait until the argument of the relation determines a string t of length L.
Thereafter use the relation at t, including all its earlier outputs. This
preserves every weight bound. Although the level and the individual
relations may have been selected in an extension, only finitely many
relations enter the splice, so it belongs to their ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable

variable {𝒩 : Set (Set ℕ)} {L : ℕ} {T : Str → Set ℕ}

/-- The relation obtained by splicing along a finite level. -/
def splice (L : ℕ) (T : Str → Set ℕ) : Set ℕ :=
  {z | ∃ t : Str, t.length = L ∧ ∃ v s : Str, encode (v, s) = z ∧ t <+: v ∧ s ∈ valueAt (T t) v}

/-- Decisions at a finite string come from at most one part of the level. -/
theorem valueAt_splice (c : Str) : valueAt (splice L T) c ⊆ valueAt (T (c.take L)) c := by
  rintro s ⟨w, hw, t, ht, v, s', e, hv, u, hu, h⟩
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective e)
  have he := List.prefix_iff_eq_take.mp (hv.trans hw)
  rw [ht] at he
  exact ⟨_, hu.trans hw, he ▸ h⟩

/-- At an infinite argument we recover every output from the selected part. -/
theorem value_splice (y : ℕ → Bool) : value (T (seg y L)) y ⊆ value (splice L T) y := by
  rintro s ⟨i, hi⟩
  exact ⟨max L i, _, length_seg _ _, _, _, rfl, seg_prefix _ (le_max_left _ _),
    _, seg_prefix _ (le_max_right _ _), hi⟩

/-- Splicing preserves arithmetic sequences of labels. -/
theorem ar_splice (h : ArithClosed 𝒩) {l : ℕ → ℕ} {U : ℕ → Str → Set ℕ}
    (hl : Ar 𝒩 fun p : ℕ × ℕ ↦ l p.1 = p.2)
    (hu : Ar 𝒩 fun p : ℕ × Str × ℕ ↦ p.2.2 ∈ U p.1 p.2.1) :
    Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ splice (l p.1) (U p.1) := by
  obtain ⟨F, hf, ef⟩ : ∃ F, Ar 𝒩 F ∧ ∀ n j, j = l n ↔ F (n, j) :=
    ⟨_, hl, fun _ _ ↦ eq_comm⟩
  obtain ⟨G, hg, eg⟩ : ∃ G, Ar 𝒩 G ∧ ∀ n t j, j ∈ U n t ↔ G (n, t, j) :=
    ⟨_, hu, fun _ _ _ ↦ Iff.rfl⟩
  simp only [splice, valueAt, Set.mem_ofPred_eq, ef, eg]
  arith h [hf, hg]

/-- Only the individual labels need to come from the ground model. -/
theorem splice_mem (h : ArithClosed 𝒩) (ht : ∀ t, T t ∈ 𝒩) : splice L T ∈ 𝒩 := by
  have hh (E : Set Str) (he : E.Finite) : Ar 𝒩 fun z : ℕ ↦ ∃ t ∈ E,
      ∃ v s : Str, encode (v, s) = z ∧ t <+: v ∧ s ∈ valueAt (T t) v := by
    induction E, he using Set.Finite.induction_on with
    | empty => exact Ar.of_iff (R := fun n : ℕ ↦ n ≠ n) (by arith h) (by simp)
    | @insert t X _ _ ih =>
      simp only [Set.exists_mem_insert]
      refine Ar.or h ?_ ih
      obtain ⟨F, hf, e⟩ : ∃ F, Ar 𝒩 F ∧ ∀ j, j ∈ T t ↔ F j :=
        ⟨_, ar_mem (ht t), fun _ ↦ Iff.rfl⟩
      simp only [valueAt, Set.mem_ofPred_eq, e]
      arith h [hf]
  exact mem_of_ar (hh _ (List.finite_length_eq Bool L))

end TopologyByExample.Forcing.RandomGuess
