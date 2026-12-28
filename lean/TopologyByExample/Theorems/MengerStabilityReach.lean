/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities

/-!
# Countable levels with a uniform infinite cardinal bound

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MengerStability

variable {D A : Type} {κ : Cardinal.{0}}

theorem union_bound (hk : ℵ₀ ≤ κ) {S : Set D} {f : D → Set A} (hs : #S ≤ κ)
    (hf : ∀ d ∈ S, #(f d) ≤ κ) : #(⋃ d ∈ S, f d : Set A) ≤ κ :=
  (mk_biUnion_le f S).trans ((mul_le_mul' hs
    (ciSup_le' fun i : S ↦ hf i.val i.property)).trans_eq (mul_eq_self hk))

/-- States reached after a prescribed number of moves. -/
def level (d : D) (next : ℕ → D → Set D) : ℕ → Set D
  | 0 => {d}
  | n + 1 => ⋃ p ∈ level d next n, next n p

theorem level_bound (hk : ℵ₀ ≤ κ) (d : D) (next : ℕ → D → Set D)
    (h : ∀ n p, #(next n p) ≤ κ) (n : ℕ) :
    #(level d next n) ≤ κ := by
  induction n with
  | zero => simpa only [level, mk_singleton] using one_le_aleph0.trans hk
  | succ n ih => exact union_bound hk ih (fun p _ ↦ h n p)

/-- An infinite chain of admissible continuations under a persistent predicate. -/
theorem follow (d : D) (next : ℕ → D → Set D) (P : ℕ → D → D → Prop)
    (h : ∀ n p, p ∈ level d next n → ∃ q ∈ next n p, P n p q) :
    ∃ u : ℕ → D, ∀ n, P n (u n) (u (n + 1)) := by
  choose g hg hp using h
  let u : ∀ n, level d next n := fun n ↦ Nat.rec (motive := fun n ↦ level d next n)
    ⟨d, rfl⟩ (fun k p ↦ ⟨g k p.val p.property,
      mem_iUnion₂.mpr ⟨p.val, p.property, hg k p.val p.property⟩⟩) n
  exact ⟨fun n ↦ (u n).val, fun n ↦ hp n _ (u n).property⟩

end TopologyByExample.MengerStability
