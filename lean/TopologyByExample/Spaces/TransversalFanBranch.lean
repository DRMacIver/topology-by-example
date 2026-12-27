/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanBasic

/-!
# A branch escaping all finite supports

Adding one new coordinate past the current cutoff gives an
infinite branch which intersects the selected neighbourhoods of
its finite approximations at arbitrarily high levels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans

open Set

/-- Exceeding a prescribed bound and the whole finite set. -/
def step (f : Finset ℕ → ℕ) (P : Finset ℕ) := max (f P) (P.sup id + 1)

theorem branch (f : Finset ℕ → ℕ) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ k : ℕ, ∃ (P : Finset ℕ) (n : ℕ), k ≤ n ∧ f P ≤ n ∧
      (∀ i < n, i ∈ A ↔ i ∈ P) ∧ n ∈ A ∧ n ∉ P := by
  let F : ℕ → Finset ℕ := Nat.rec ∅ fun _ P ↦ insert (step f P) P
  let m (n : ℕ) := step f (F n)
  have hF (n : ℕ) : F (n + 1) = insert (m n) (F n) := rfl
  have hlt (n i : ℕ) (hi : i ∈ F n) : i < m n := by
    have hi' : i ≤ (F n).sup id := Finset.le_sup (f := id) hi
    exact (Nat.lt_succ_of_le hi').trans_le (le_max_right _ _)
  have hm : StrictMono m := by
    apply strictMono_nat_of_lt_succ
    intro n
    exact hlt (n + 1) (m n) (by rw [hF]; exact Finset.mem_insert_self _ _)
  have ha (n : ℕ) : F n = (Finset.range n).image m := by
    induction n with
    | zero => simp [F]
    | succ n ih => rw [hF, ih, Finset.range_add_one, Finset.image_insert]
  refine ⟨range m, infinite_range_of_injective hm.injective, fun k ↦
    ⟨F k, m k, hm.id_le k, le_max_left _ _, ?_, mem_range_self k, ?_⟩⟩
  · intro i hi
    rw [ha, Finset.mem_image]
    constructor
    · rintro ⟨j, rfl⟩
      exact ⟨j, Finset.mem_range.mpr (hm.lt_iff_lt.mp hi), rfl⟩
    rintro ⟨j, _, rfl⟩
    exact mem_range_self _
  exact fun h ↦ (hlt k _ h).false

end TopologyByExample.TransversalFans
