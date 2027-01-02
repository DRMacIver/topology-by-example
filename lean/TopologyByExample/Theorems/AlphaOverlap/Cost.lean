/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Ordinal.Principal

/-!
# The cost of decreasing either of two ordinals

We need a bound that decreases strictly when either coordinate
decreases, and stays below any additively principal ordinal that
bounds both coordinates. The natural sum works. To see the bound
directly, divide the two axes into blocks of length ω^ξ. Entering
the block with indices m, n costs at most ω^ξ · (m+n), and the
remaining cost is bounded by the natural sum of the offsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Ordinal

namespace TopologyByExample.Alpha.Overlap

/-- The natural sum of ordinals, via its defining recursion. -/
def naturalSum (x y : Ordinal.{0}) : Ordinal.{0} :=
  max (⨆ a : Iio x, succ (naturalSum a.val y))
      (⨆ b : Iio y, succ (naturalSum x b.val))
termination_by (x, y)
decreasing_by
  · exact Prod.Lex.left _ _ a.property
  exact Prod.Lex.right _ b.property

variable {x y a b δ : Ordinal.{0}}

/-- Decreasing the first ordinal strictly decreases the cost. -/
theorem naturalSum_left (h : a < x) (y : Ordinal.{0}) :
    naturalSum a y < naturalSum x y := by
  conv_rhs => rw [naturalSum]
  exact lt_of_lt_of_le (lt_succ _) <|
    (Ordinal.le_iSup (fun i : Iio x ↦ succ (naturalSum i.val y)) ⟨a, h⟩).trans (le_max_left _ _)

/-- Decreasing the second ordinal strictly decreases the cost. -/
theorem naturalSum_right (x : Ordinal.{0}) (h : b < y) :
    naturalSum x b < naturalSum x y := by
  conv_rhs => rw [naturalSum]
  exact lt_of_lt_of_le (lt_succ _) <|
    (Ordinal.le_iSup (fun i : Iio y ↦ succ (naturalSum x i.val)) ⟨b, h⟩).trans (le_max_right _ _)

private theorem sum_le (hx : ∀ u < x, naturalSum u y < δ)
    (hy : ∀ v < y, naturalSum x v < δ) : naturalSum x y ≤ δ := by
  rw [naturalSum]
  exact max_le (Ordinal.iSup_le fun i ↦ succ_le_iff.mpr (hx _ i.property))
    (Ordinal.iSup_le fun i ↦ succ_le_iff.mpr (hy _ i.property))

private theorem shift (ha : ∀ u < a, ∀ v ≤ b + y, naturalSum u v < δ)
    (hb : ∀ u ≤ a + x, ∀ v < b, naturalSum u v < δ) :
    naturalSum (a + x) (b + y) ≤ δ + naturalSum x y := by
  induction x using WellFoundedLT.induction generalizing y with
  | ind x iha =>
    induction y using WellFoundedLT.induction with
    | ind y ihb =>
      apply sum_le
      · intro u hu
        rcases lt_or_ge u a with hl | hl
        · exact (ha u hl _ le_rfl).trans_le le_self_add
        have hh := (Ordinal.sub_lt_of_le hl).mpr hu
        have h := iha _ hh ha fun i hi ↦ hb i (hi.trans (add_le_add_right hh.le a))
        rw [Ordinal.add_sub_cancel_of_le hl] at h
        exact h.trans_lt (add_lt_add_right (naturalSum_left hh y) _)
      intro v hv
      rcases lt_or_ge v b with hl | hl
      · exact (hb _ le_rfl v hl).trans_le le_self_add
      have hh := (Ordinal.sub_lt_of_le hl).mpr hv
      have h := ihb _ hh fun i hi j hj ↦ ha i hi j (hj.trans (add_le_add_right hh.le b))
      rw [Ordinal.add_sub_cancel_of_le hl] at h
      exact h.trans_lt (add_lt_add_right (naturalSum_right x hh) _)

private theorem blocks (hδ : ∀ u < δ, ∀ v < δ, naturalSum u v < δ)
    (m n : ℕ) {x y : Ordinal.{0}}
    (hx : x < δ * (m : Ordinal) + δ) (hy : y < δ * (n : Ordinal) + δ) :
    naturalSum x y < δ * ((m + n : ℕ) : Ordinal) + δ := by
  have ha : ∀ u < δ * (m : Ordinal), ∀ v ≤ y, naturalSum u v < δ * ((m + n : ℕ) : Ordinal) := by
    cases m with
    | zero => simp
    | succ m =>
      rw [Nat.succ_add, Nat.cast_succ, Nat.cast_succ, mul_add_one, mul_add_one]
      exact fun u hu v hv ↦ blocks hδ m n hu (hv.trans_lt hy)
  have hb : ∀ u ≤ x, ∀ v < δ * (n : Ordinal), naturalSum u v < δ * ((m + n : ℕ) : Ordinal) := by
    cases n with
    | zero => simp
    | succ n =>
      rw [Nat.add_succ m n, Nat.cast_succ, Nat.cast_succ, mul_add_one, mul_add_one]
      exact fun u hu v hv ↦ blocks hδ m n (hu.trans_lt hx) hv
  rcases lt_or_ge x (δ * (m : Ordinal)) with h | h
  · exact (ha x h y le_rfl).trans_le le_self_add
  rcases lt_or_ge y (δ * (n : Ordinal)) with k | k
  · exact (hb x le_rfl y k).trans_le le_self_add
  have hs := shift (x := x - δ * m) (y := y - δ * n) (a := δ * m) (b := δ * n)
    (δ := δ * ((m + n : ℕ) : Ordinal)) (by rwa [Ordinal.add_sub_cancel_of_le k])
    (by rwa [Ordinal.add_sub_cancel_of_le h])
  rw [Ordinal.add_sub_cancel_of_le h, Ordinal.add_sub_cancel_of_le k] at hs
  exact hs.trans_lt (add_lt_add_right
    (hδ _ ((Ordinal.sub_lt_of_le h).mpr hx) _ ((Ordinal.sub_lt_of_le k).mpr hy)) _)
termination_by m + n
decreasing_by all_goals omega

/-- The cost stays below an additively principal bound. -/
theorem naturalSum_lt (hδ : IsPrincipal (· + ·) δ) (hx : x < δ) (hy : y < δ) :
    naturalSum x y < δ := by
  rcases isPrincipal_add_iff_zero_or_omega0_opow.mp hδ with rfl | ⟨α, rfl⟩
  · exact (hx.not_ge zero_le).elim
  clear hδ
  induction α using WellFoundedLT.induction generalizing x y with
  | ind α ih =>
    by_cases h : α = 0
    · subst α
      simp only [opow_zero, lt_one_iff] at hx hy
      subst x y
      change naturalSum 0 0 < (ω : Ordinal.{0}) ^ (0 : Ordinal.{0})
      rw [opow_zero]
      exact (sum_le (δ := 0) (fun _ h ↦ (h.not_ge zero_le).elim)
        (fun _ h ↦ (h.not_ge zero_le).elim)).trans_lt zero_lt_one
    obtain ⟨μ, hm, n, hn⟩ := (lt_omega0_opow h).mp (max_lt hx hy)
    have hl := hn.trans_le (le_self_add (a := ω ^ μ * n) (b := ω ^ μ))
    have hu := blocks (fun _ hx _ hy ↦ ih μ hm hx hy) n n
      ((le_max_left _ _).trans_lt hl) ((le_max_right _ _).trans_lt hl)
    exact hu.trans (by
      rw [← mul_add_one, ← Nat.cast_add_one]
      exact opow_mul_lt_opow (natCast_lt_omega0 _) hm)

end TopologyByExample.Alpha.Overlap
