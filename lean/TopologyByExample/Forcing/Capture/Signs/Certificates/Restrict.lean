/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Condition
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Passing to a large subtable

A witness to largeness consists of a finite list of letters, with possible repetitions.
A condition on the letters restricts the list to some nonempty subset of its indices.
The size and bias estimates are stated with integer parameters, so a witness can be
recognized by tests on finite objects.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Mass

variable {α : Type*} [Fintype α] {s t : Finset α}

/-- Uniform mass on a specified nonempty subset. -/
def onSet (h : s.Nonempty) : Mass α where
  wt a := bit (a ∈ s) / s.card
  nonneg a := div_nonneg (bit_nonneg _) (Nat.cast_nonneg _)
  total := by
    rw [← Finset.sum_div]
    have hsum : ∑ a, bit (a ∈ s) = ∑ _a ∈ s, (1 : ℝ) := by
      classical
      have h' := Finset.sum_subset (f := fun a ↦ bit (a ∈ s)) (Finset.subset_univ s)
        (fun _ _ he ↦ bit_false he)
      rw [← h']
      exact Finset.sum_congr rfl fun _ he ↦ bit_true he
    rw [hsum, Finset.sum_const, nsmul_eq_mul, mul_one, div_self]
    exact_mod_cast (Finset.card_pos.mpr h).ne'

theorem avg_onSet (hs : s.Nonempty) (f : α → ℝ) :
    (onSet hs).avg f = (∑ x ∈ s, f x) / s.card := by
  rw [avg, ← Finset.sum_subset (Finset.subset_univ s), Finset.sum_div]
  · refine Finset.sum_congr rfl fun x hx ↦ ?_
    change bit (x ∈ s) / s.card * f x = _
    rw [bit_true hx, div_mul_eq_mul_div, one_mul]
  · intro x _ hx
    simp [onSet, hx]

theorem onSet_pos (hs : s.Nonempty) (x : α) : 0 < (onSet hs).wt x ↔ x ∈ s := by
  by_cases h : x ∈ s
  · have hc : 0 < (s.card : ℝ) := by exact_mod_cast Finset.card_pos.mpr hs
    exact iff_of_true (div_pos (by rw [bit_true h]; exact one_pos) hc) h
  simp [onSet, h]

theorem onSet_restrict (hs : s.Nonempty) (ht : t.Nonempty) (hsub : t ⊆ s) (f : α → ℝ) :
    (onSet hs).avg (fun x ↦ bit (x ∈ t) * f x) =
      t.card / (s.card : ℝ) * (onSet ht).avg f := by
  rw [avg_onSet, avg_onSet, ← Finset.sum_subset hsub]
  · have ht' := Finset.card_pos.mpr ht
    have hs' := Finset.card_pos.mpr hs
    have he : (∑ x ∈ t, bit (x ∈ t) * f x) = ∑ x ∈ t, f x :=
      Finset.sum_congr rfl fun x hx ↦ by rw [bit_true hx, one_mul]
    rw [he]
    field_simp
  · exact fun x _ hx ↦ by simp [hx]

theorem onSet_bit (hs : s.Nonempty) (hsub : t ⊆ s) :
    (onSet hs).avg (fun x ↦ bit (x ∈ t)) = t.card / (s.card : ℝ) := by
  rw [avg_onSet, ← Finset.sum_subset hsub (fun _ _ hx ↦ bit_false hx)]
  congr 1
  exact Eq.trans (Finset.sum_congr (g := fun _ ↦ (1 : ℝ)) rfl fun _ hx ↦ bit_true hx)
    (by simp)

/-- Frequency can be computed on the corresponding subtable. -/
theorem onSet_filter (hs : s.Nonempty) (p : α → Prop) [DecidablePred p] :
    (onSet hs).avg (fun x ↦ bit (p x)) = (s.filter p).card / (s.card : ℝ) := by
  rw [← onSet_bit hs (Finset.filter_subset p s)]
  refine (onSet hs).congr fun x hx ↦ ?_
  exact congrArg bit (by simp [(onSet_pos hs x).mp hx])

end Mass

namespace Table

variable {G α : Type*} [AddCommGroup G] [Finite G] [Fintype α]
  (T : Table G) (g : α → G) {s t : Finset α} {E : Finset G}

/-- After conditioning on a fraction at least `1 / K`, a bound of `1 / K ^ 16`
can be replaced by `1 / K ^ 2`. The increase in the number of exceptions is
paid for by the decrease in the denominator. -/
theorem condition {K : ℕ} (hk : 2 ≤ K) {hs : s.Nonempty} (ht : t.Nonempty)
    (hsub : t ⊆ s) (hp : s.card ≤ t.card * K)
    (hq : T.Quiet (Mass.onSet hs) g E (1 / (K : ℝ) ^ 16)) :
    ∃ A, T.Quiet (Mass.onSet ht) g A (1 / (K : ℝ) ^ 2) ∧
      A.card * K ^ 2 ≤ E.card * K ^ 16 := by
  classical
  let _ := Fintype.ofFinite G
  let A := Finset.univ.filter fun a ↦ 1 / (K : ℝ) ^ 2 < |T.bias (Mass.onSet ht) g a|
  refine ⟨A, fun a ha ↦ le_of_not_gt fun h ↦ ha (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩),
    ?_⟩
  have hK : 2 ≤ (K : ℝ) := by exact_mod_cast hk
  have hK0 : 0 < (K : ℝ) := by linarith
  have hs0 := Finset.card_pos.mpr hs
  have hratio : 1 / (K : ℝ) ≤ t.card / (s.card : ℝ) := by
    rw [div_le_div_iff₀ hK0 (by positivity), one_mul]
    exact_mod_cast hp
  let w x := bit (x ∈ t)
  have hw (x) : |w x| ≤ 1 := by by_cases h : x ∈ t <;> simp [w, h]
  have hA (a) (ha : a ∈ A) :
      1 / (K : ℝ) ^ 3 ≤ |(Mass.onSet hs).avg (fun x ↦ w x * T.val a (g x))| := by
    obtain ⟨-, h⟩ := Finset.mem_filter.mp ha
    unfold w
    rw [Mass.onSet_restrict hs ht hsub, abs_mul, abs_of_nonneg (by positivity :
      0 ≤ t.card / (s.card : ℝ))]
    refine le_trans ?_ (mul_le_mul hratio h.le (by positivity) (by positivity))
    rw [div_mul_div_comm, one_mul, ← pow_succ']
  have H := T.heavy_bound _ g hq (by positivity) hw (by positivity) hA
  have he : (K : ℝ) ^ 2 / (K : ℝ) ^ 16 ≤
      (1 / (K : ℝ) ^ 3) ^ 2 - 1 / (K : ℝ) ^ 16 := by
    rw [div_pow, one_pow, ← pow_mul, show 3 * 2 = 6 from rfl]
    have hp : (K : ℝ) ^ 2 + 1 ≤ (K : ℝ) ^ 10 := by
      calc
        _ ≤ (K : ℝ) ^ 3 := by nlinarith
        _ ≤ _ := pow_le_pow_right₀ (by linarith) (by decide)
    field_simp
    linarith
  have h := (mul_le_mul_of_nonneg_left he (Nat.cast_nonneg A.card)).trans H
  rw [← mul_div_assoc, div_le_iff₀ (by positivity)] at h
  exact_mod_cast h

end Table

end TopologyByExample.Forcing.CaptureSmall
