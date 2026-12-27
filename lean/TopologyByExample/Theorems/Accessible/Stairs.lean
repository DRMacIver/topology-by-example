/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Smooth

/-!
# Matching two ordered paths by a monotone staircase

Move one coordinate at a time, keeping the left label below the right
label. If neither side can finish, look at the first obstruction on
each side. The order condition then supplies a new running extreme
reachable before the obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- A staircase to a vertex, constrained on the square through `m`. -/
inductive Stairs (A B : ℕ → ℝ) (m : ℕ) : ℕ → ℕ → Prop
  | start : A 0 ≤ B 0 → Stairs A B m 0 0
  | advanceL {i j} : Stairs A B m i j → (i + 1 ≤ m → j ≤ m → A (i + 1) ≤ B j) →
      Stairs A B m (i + 1) j
  | advanceR {i j} : Stairs A B m i j → (i ≤ m → j + 1 ≤ m → A i ≤ B (j + 1)) →
      Stairs A B m i (j + 1)

namespace Stairs

variable {A B : ℕ → ℝ} {i j m : ℕ}

theorem extendL (h : Stairs A B m i j) {a : ℕ} (ha : i ≤ a)
    (hf : ∀ k, i < k → k ≤ a → k ≤ m → j ≤ m → A k ≤ B j) : Stairs A B m a j := by
  induction a, ha using Nat.le_induction with
  | base => exact h
  | succ a hi ih =>
    exact (ih fun _ hh h' ↦ hf _ hh (Nat.le_succ_of_le h')).advanceL
      (hf _ (Nat.lt_succ_of_le hi) le_rfl)

theorem extendR (h : Stairs A B m i j) {b : ℕ} (hb : j ≤ b)
    (hf : ∀ k, j < k → k ≤ b → i ≤ m → k ≤ m → A i ≤ B k) : Stairs A B m i b := by
  induction b, hb using Nat.le_induction with
  | base => exact h
  | succ b hj ih =>
    exact (ih fun _ hh h' ↦ hf _ hh (Nat.le_succ_of_le h')).advanceR
      (hf _ (Nat.lt_succ_of_le hj) le_rfl)

theorem initial (h : Stairs A B m i j) : A 0 ≤ B 0 := by
  induction h with
  | start h => exact h
  | advanceL _ _ ih => exact ih
  | advanceR _ _ ih => exact ih

private theorem escape {n : ℕ} (ho : Ordered A B) (h : Stairs A B m i j) (hi : i ≤ m)
    (hj : j ≤ m) (ha : ∀ k ≤ i, A i ≤ A k) (hb : ∀ k ≤ j, B k ≤ B j)
    (hn : 2 * m ≤ i + j + n) : Stairs A B m (m + 1) (m + 1) := by
  classical
  induction n using Nat.strong_induction_on generalizing i j with
  | ind n ih =>
    by_cases h₁ : ∃ a, i < a ∧ a ≤ m ∧ B j < A a
    · by_cases h₂ : ∃ b, j < b ∧ b ≤ m ∧ B b < A i
      · let a := Nat.find h₁
        let b := Nat.find h₂
        obtain ⟨hia, ham, hae⟩ := Nat.find_spec h₁
        obtain ⟨hjb, hbm, hbe⟩ := Nat.find_spec h₂
        have hl (k) (hk : i < k) (hk' : k < a) : A k ≤ B j :=
          le_of_not_gt fun he ↦ Nat.find_min h₁ hk' ⟨hk, hk'.le.trans ham, he⟩
        have hr (k) (hk : j < k) (hk' : k < b) : A i ≤ B k :=
          le_of_not_gt fun he ↦ Nat.find_min h₂ hk' ⟨hk, hk'.le.trans hbm, he⟩
        by_cases h₃ : ∀ k ≤ a, B b < A k
        · have h₄ : ¬∀ k ≤ b, B k < A a := ho a b h₃
          push Not at h₄
          obtain ⟨k, hk, hk'⟩ := h₄
          have hu : ∃ s, A a ≤ B s := ⟨k, hk'⟩
          let s := Nat.find hu
          have hs : A a ≤ B s := Nat.find_spec hu
          have hjs : j < s := lt_of_not_ge fun hh ↦
            hae.not_ge (hs.trans (hb s hh))
          have hsb : s < b := lt_of_le_of_ne ((Nat.find_min' hu hk').trans hk) (fun he ↦ by
            have hh := h₃ a le_rfl
            rw [he] at hs
            exact hh.not_ge hs)
          have hv := h.extendR hjs.le
            (fun _ hu' hv' _ _ ↦ hr _ hu' (hv'.trans_lt hsb))
          refine ih (2 * m - (i + s)) (by omega) hv hi (by omega) ha ?_ (by omega)
          intro k hk
          rcases hk.eq_or_lt with rfl | hk
          · exact le_rfl
          exact (lt_of_not_ge (Nat.find_min hu hk)).le.trans hs
        push Not at h₃
        obtain ⟨k, hk, hk'⟩ := h₃
        have hu : ∃ s, A s ≤ B b := ⟨k, hk'⟩
        let s := Nat.find hu
        have hs : A s ≤ B b := Nat.find_spec hu
        have his : i < s := lt_of_not_ge fun hh ↦ hbe.not_ge ((ha s hh).trans hs)
        have hsa : s < a := lt_of_le_of_ne ((Nat.find_min' hu hk').trans hk) (fun he ↦ by
          have hh := hbe.trans_le ((ha 0 (Nat.zero_le _)).trans
            (h.initial.trans (hb 0 (Nat.zero_le _))))
          rw [he] at hs
          exact hae.not_ge (hs.trans hh.le))
        have hv := h.extendL his.le (fun _ hu' hv' _ _ ↦ hl _ hu' (hv'.trans_lt hsa))
        refine ih (2 * m - (s + j)) (by omega) hv (by omega) hj ?_ hb (by omega)
        intro k hk
        rcases hk.eq_or_lt with rfl | hk
        · exact le_rfl
        exact hs.trans (lt_of_not_ge (Nat.find_min hu hk)).le
      have hR := h.extendR (b := m + 1) (by omega)
        (fun k hk _ _ hkm ↦ le_of_not_gt fun hh ↦ h₂ ⟨k, hk, hkm, hh⟩)
      exact hR.extendL (by omega) (fun _ _ _ _ hh ↦ False.elim (by omega))
    have hL := h.extendL (a := m + 1) (by omega)
      (fun k hk _ hkm _ ↦ le_of_not_gt fun hh ↦ h₁ ⟨k, hk, hkm, hh⟩)
    exact hL.extendR (by omega) (fun _ _ _ hh ↦ False.elim (by omega))

/-- A finite matching of both legs, followed by one spare step per side. -/
theorem complete (ho : Ordered A B) (h₀ : A 0 ≤ B 0) (m : ℕ) :
    Stairs A B m (m + 1) (m + 1) :=
  escape (n := 2 * m) ho (.start h₀) (Nat.zero_le _) (Nat.zero_le _)
    (fun i hi ↦ by rw [Nat.eq_zero_of_le_zero hi])
    (fun i hi ↦ by rw [Nat.eq_zero_of_le_zero hi]) (by omega)

end Stairs

end TopologyByExample.Accessible
