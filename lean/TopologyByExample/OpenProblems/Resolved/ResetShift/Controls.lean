/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
import Mathlib.Topology.UnitInterval

/-!
# Sliding from isolated controls to alternating controls

For a sequence of numbers in the unit interval with no adjacent nonzero entries,
continuously change the controls from right to left. First reduce the old entries
to zero. After a gap insert a one at each even site. At each time strictly before
the end there is still an unchanged left tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ResetShift

open Set
open scoped unitInterval

/-- A control sequence may only be nonzero at isolated sites. -/
def Separated (s : ℤ → I) : Prop := ∀ i, s i = 0 ∨ s (i + 1) = 0

/-- The final controls reset the state at every even site. -/
def target (i : ℤ) : I := if i % 2 = 0 then 1 else 0

theorem separated_target : Separated target := by
  intro i
  unfold target
  split_ifs <;> simp
  omega

/-- Decreasing in both the site and the time. Sites with clock above four are untouched. -/
def clock (i : ℤ) (t : I) : ℝ := (1 - t.val) * (4 + ((-i).toNat : ℝ))

theorem continuous_clock (i : ℤ) : Continuous (clock i) := by
  unfold clock
  fun_prop

theorem clock_mono {i j : ℤ} (h : i ≤ j) (t : I) : clock j t ≤ clock i t := by
  exact mul_le_mul_of_nonneg_left
    (add_le_add_right (Nat.cast_le.mpr (show (-j).toNat ≤ (-i).toNat by omega)) _)
    (sub_nonneg.mpr t.property.2)

private theorem clock_next (i : ℤ) (t : I) : clock i t ≤ clock (i + 1) t + 1 := by
  have h : ((-i).toNat : ℝ) ≤ ((-(i + 1)).toNat : ℝ) + 1 := by
    exact_mod_cast (show (-i).toNat ≤ (-(i + 1)).toNat + 1 by omega)
  unfold clock
  nlinarith [mul_le_mul_of_nonneg_left h (sub_nonneg.mpr t.property.2), t.property.1]

theorem exists_left {t : I} (ht : t ≠ 1) : ∃ i, 4 < clock i t := by
  have ht' : t.val < 1 := lt_of_le_of_ne t.property.2 (fun h ↦ ht (Subtype.ext h))
  obtain ⟨n, hn⟩ := exists_nat_gt (4 / (1 - t.val))
  refine ⟨-(n : ℤ), ?_⟩
  rw [clock, neg_neg, Int.toNat_natCast, mul_comm, ← div_lt_iff₀ (sub_pos.mpr ht')]
  linarith

/-- Clip a real value to the unit interval. -/
def cut (x : ℝ) : I := projIcc 0 1 zero_le_one x

/-- Leave a gap between switching off the old controls and turning on the new ones. -/
def slide (i : ℤ) (t a : I) : I :=
  max (cut (clock i t - 3) * a) (cut (2 - clock i t) * target i)

theorem continuous_slide (i : ℤ) : Continuous fun z : I × I ↦ slide i z.1 z.2 := by
  have hc := (continuous_clock i).comp (continuous_fst (Y := I))
  have hcut : Continuous cut := continuous_projIcc (h := zero_le_one)
  unfold slide
  exact ((hcut.comp (hc.sub (continuous_const (y := 3)))).mul continuous_snd).max
    ((hcut.comp ((continuous_const (y := 2)).sub hc)).mul (continuous_const (y := target i)))

theorem slide_old {i : ℤ} {t : I} (hc : 4 ≤ clock i t) (a : I) : slide i t a = a := by
  have ho : cut (clock i t - 3) = 1 := projIcc_of_right_le _ (by linarith)
  have hn : cut (2 - clock i t) = 0 := projIcc_of_le_left _ (by linarith)
  rw [slide, ho, hn, one_mul, zero_mul, max_eq_left (show (0 : I) ≤ a from a.property.1)]

theorem slide_zero (i : ℤ) (a : I) : slide i 0 a = a :=
  slide_old (by simp [clock]) a

theorem slide_one (i : ℤ) (a : I) : slide i 1 a = target i := by
  have ho : cut (clock i 1 - 3) = 0 := projIcc_of_le_left _ (by norm_num [clock])
  have hn : cut (2 - clock i 1) = 1 := projIcc_of_right_le _ (by norm_num [clock])
  rw [slide, ho, hn, zero_mul, one_mul, max_eq_right
    (show (0 : I) ≤ target i from (target i).property.1)]

private theorem slide_cases {i : ℤ} {t a : I} (h : slide i t a ≠ 0) :
    (3 < clock i t ∧ a ≠ 0) ∨ (clock i t < 2 ∧ target i ≠ 0) := by
  by_contra! hf
  have ho : cut (clock i t - 3) * a = 0 := by
    rcases le_or_gt (clock i t) 3 with hc | hc
    · exact mul_eq_zero.mpr (.inl (projIcc_of_le_left _ (by linarith)))
    · rw [hf.1 hc, mul_zero]
  have hn : cut (2 - clock i t) * target i = 0 := by
    rcases le_or_gt 2 (clock i t) with hc | hc
    · exact mul_eq_zero.mpr (.inl (projIcc_of_le_left _ (by linarith)))
    · rw [hf.2 hc, mul_zero]
  exact h (by rw [slide, ho, hn, max_self])

theorem separated_slide {s : ℤ → I} (hs : Separated s) (t : I) :
    Separated fun i ↦ slide i t (s i) := by
  intro i
  by_contra! h
  rcases slide_cases h.1 with ⟨h1, ha⟩ | ⟨h1, ha⟩ <;>
    rcases slide_cases h.2 with ⟨h2, hb⟩ | ⟨h2, hb⟩
  · exact hb ((hs i).resolve_left ha)
  · linarith [clock_next i t]
  · linarith [clock_mono (show i ≤ i + 1 by omega) t]
  · exact hb ((separated_target i).resolve_left ha)

end TopologyByExample.OpenProblems.Resolved.ResetShift
