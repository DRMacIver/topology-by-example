/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Star
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Profiles of the Ingram bond

Each leg is drawn as a succession of excursions, with odd parameters at the centre of the
target star and the intermediate even parameters at successively labelled outer marks.
We use the scaled parameter on the horizontal axis. The final excursion continues past
the last subdivision point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OdSpace

variable {n : ℕ}

/-- The height of each intermediate excursion on the given input leg. -/
def peak (i : Fin (n + 1)) : ℝ := 2 - (i.val : ℝ) / n

theorem peak_mem (i : Fin (n + 1)) : peak i ∈ Icc 1 2 := by
  unfold peak
  have hd : 0 ≤ (i.val : ℝ) / n := by positivity
  refine ⟨?_, by linarith⟩
  by_cases hn : n = 0
  · simp [hn]
  have hp : 0 < (n : ℝ) := by positivity
  have h : (i.val : ℝ) / n ≤ 1 := (div_le_one hp).mpr <| by
    exact_mod_cast (Nat.lt_succ_iff.mp i.isLt)
  linarith

@[simp] theorem peak_zero (n : ℕ) : peak (0 : Fin (n + 1)) = 2 := by simp [peak]

theorem one_le_index {q : Fin (n + 1)} (hq : q ≠ 0) : 1 ≤ (q.val : ℝ) := by
  have h : 1 ≤ q.val := Nat.one_le_iff_ne_zero.mpr (fun e ↦ hq (Fin.ext e))
  exact_mod_cast h

theorem index_le (q : Fin (n + 1)) : (q.val : ℝ) ≤ n := by
  exact_mod_cast Nat.lt_succ_iff.mp q.isLt

/-- Radial position on each output leg for input label `i` and scaled parameter `s`. -/
def profile (i : Fin (n + 1)) (s : ℝ) (q : Fin (n + 1)) : ℝ :=
  if q = 0 then max 0 (max (2 * (1 - s)) (s - (2 * (n : ℝ) + 1)))
  else peak i * max 0 (1 - |s - 2 * (q.val : ℝ)|)

@[fun_prop] theorem continuous_profile (i q : Fin (n + 1)) :
    Continuous (fun s ↦ profile i s q) := by
  by_cases hq : q = 0 <;> simp only [profile, hq, ↓reduceIte] <;> fun_prop

variable {s : ℝ} {i q j : Fin (n + 1)}

theorem profile_nonzero_zero (h : profile i s 0 ≠ 0) :
    s < 1 ∨ 2 * (n : ℝ) + 1 < s := by
  by_contra! he
  have h₁ : 2 * (1 - s) ≤ 0 := by linarith [he.1]
  have h₂ : s - (2 * (n : ℝ) + 1) ≤ 0 := by linarith [he.2]
  exact h (by simp only [profile, ↓reduceIte, max_eq_left (max_le h₁ h₂)])

theorem profile_nonzero_ne (hq : q ≠ 0) (h : profile i s q ≠ 0) :
    2 * (q.val : ℝ) - 1 < s ∧ s < 2 * (q.val : ℝ) + 1 := by
  have hh : |s - 2 * (q.val : ℝ)| < 1 := by
    by_contra! he
    exact h (by simp [profile, hq, max_eq_left (sub_nonpos.mpr he)])
  rw [abs_lt] at hh
  constructor <;> linarith [hh.1, hh.2]

theorem profile_eq_zero_of_index (hq : q ≠ 0)
    (hl : 2 * (q.val : ℝ) - 1 ≤ s) (hu : s ≤ 2 * (q.val : ℝ) + 1)
    (hj : j ≠ q) : profile i s j = 0 := by
  by_contra h
  by_cases hj0 : j = 0
  · subst j
    rcases profile_nonzero_zero h with h | h <;> linarith [one_le_index hq, index_le q]
  obtain ⟨ha, hb⟩ := profile_nonzero_ne hj0 h
  rcases lt_or_gt_of_ne hj with h | h
  · have h' : (j.val : ℝ) + 1 ≤ q.val := by exact_mod_cast (show j.val + 1 ≤ q.val from h)
    linarith
  · have h' : (q.val : ℝ) + 1 ≤ j.val := by exact_mod_cast (show q.val + 1 ≤ j.val from h)
    linarith

theorem profile_unique (hq : profile i s q ≠ 0) (hj : profile i s j ≠ 0) : q = j := by
  by_cases he : q = 0
  · subst q
    by_contra hn
    obtain ⟨ha, hb⟩ := profile_nonzero_ne (Ne.symm hn) hj
    rcases profile_nonzero_zero hq with h | h <;> linarith [one_le_index (Ne.symm hn), index_le j]
  obtain ⟨ha, hb⟩ := profile_nonzero_ne he hq
  exact by_contra fun hn ↦ hj (profile_eq_zero_of_index he ha.le hb.le (Ne.symm hn))

/-- The point of the star prescribed by a profile. -/
def trace (i : Fin (n + 1)) (s : ℝ) : Star (n + 1) :=
  ⟨fun q ↦ projIcc (0 : ℝ) 1 zero_le_one (profile i s q / 2), by
    intro q j hq hj
    exact profile_unique (i := i) (s := s) (q := q) (j := j)
      (fun he ↦ hq (by simp [he])) (fun he ↦ hj (by simp [he]))⟩

@[fun_prop] theorem continuous_trace (i : Fin (n + 1)) : Continuous (trace i) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro q
  exact continuous_projIcc.comp ((continuous_profile i q).div_const _)

theorem trace_eq_leg {r : ℝ} (he : profile i s q = r)
    (hz : ∀ j, j ≠ q → profile i s j = 0) : trace i s = leg q r := by
  apply Subtype.ext
  funext j
  by_cases hj : j = q
  · simp [trace, leg, hj, he]
  · simp [trace, leg, hj, hz j hj]

theorem trace_first (i : Fin (n + 1)) (hs : s ≤ 1) : trace i s = leg 0 (2 * (1 - s)) := by
  apply trace_eq_leg
  · have hn : (0 : ℝ) ≤ n := by positivity
    have h : s - (2 * (n : ℝ) + 1) ≤ 2 * (1 - s) := by linarith
    have h' : 0 ≤ 2 * (1 - s) := by linarith
    simp only [profile, ↓reduceIte, max_eq_left h, max_eq_right h']
  · intro j hj
    by_contra h
    linarith [(profile_nonzero_ne hj h).1, one_le_index hj]

theorem trace_last (i : Fin (n + 1)) (hs : 2 * (n : ℝ) + 1 ≤ s) :
    trace i s = leg 0 (s - (2 * (n : ℝ) + 1)) := by
  apply trace_eq_leg
  · have hn : (0 : ℝ) ≤ n := by positivity
    have h : 2 * (1 - s) ≤ s - (2 * (n : ℝ) + 1) := by linarith
    simp only [profile, ↓reduceIte, max_eq_right h, max_eq_right (sub_nonneg.mpr hs)]
  · intro j hj
    by_contra h
    linarith [(profile_nonzero_ne hj h).2, index_le j]

theorem trace_middle (i : Fin (n + 1)) (hq : q ≠ 0)
    (hl : 2 * (q.val : ℝ) - 1 ≤ s) (hu : s ≤ 2 * (q.val : ℝ) + 1) :
    trace i s = leg q (peak i * (1 - |s - 2 * (q.val : ℝ)|)) := by
  apply trace_eq_leg _ (fun _ ↦ profile_eq_zero_of_index hq hl hu)
  have h : |s - 2 * (q.val : ℝ)| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
  simp [profile, hq, max_eq_right (sub_nonneg.mpr h)]

end TopologyByExample.OdSpace
