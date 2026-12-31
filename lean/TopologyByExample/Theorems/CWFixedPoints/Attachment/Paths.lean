/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Interval
import Mathlib.Topology.Homotopy.Basic

/-!
# Changing families of paths inside a contractible neighbourhood

Two path families with the same endpoints can be exchanged where a
contraction sends their values to a common point. Pause at the endpoints,
then taper the contraction during those pauses to keep both endpoints
fixed. A cutoff in the parameter space localizes this deformation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- Run a path in the middle third of the time interval. -/
def delay : C(I, I) := ⟨fun t ↦ clamp (3 * (t : ℝ) - 1), by fun_prop⟩

theorem delay_zero : delay 0 = 0 := clamp_zero (by norm_num)

theorem delay_one : delay 1 = 1 := clamp_one (by norm_num)

/-- Taper a deformation to zero at both endpoints. -/
def taper : C(I, I) :=
  ⟨fun t ↦ clamp (min (3 * (t : ℝ)) (3 - 3 * (t : ℝ))), by fun_prop⟩

theorem taper_zero : taper 0 = 0 := clamp_zero (by norm_num)

theorem taper_one : taper 1 = 0 := clamp_zero (by norm_num)

theorem delay_cases (t : I) : delay t = 0 ∨ delay t = 1 ∨ taper t = 1 := by
  by_cases h : 3 * (t : ℝ) ≤ 1
  · exact Or.inl (clamp_zero (by linarith))
  by_cases h' : 2 ≤ 3 * (t : ℝ)
  · exact Or.inr (Or.inl (clamp_one (by linarith)))
  exact Or.inr (Or.inr (clamp_one (le_min (by linarith) (by linarith))))

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Exchange a continuous family of paths for one that is continuous
where the cutoff is nonzero. Endpoints stay fixed. -/
theorem match_paths (A : C(I × X, Y)) (B : I × X → Y) (v : C(X, I))
    (hB : ContinuousOn B {w | v w.2 ≠ 0})
    (he : ∀ s, v s ≠ 0 → B (0, s) = A (0, s) ∧ B (1, s) = A (1, s))
    (D : C(I × Y, Y)) (h₀ : ∀ y, D (0, y) = y)
    (hc : ∀ s, v s ≠ 0 → ∀ t, D (1, A (t, s)) = D (1, B (t, s))) :
    ∃ F : C(I × I × X, Y),
      (∀ t s, F (0, t, s) = A (delay t, s)) ∧
      (∀ u s, F (u, 0, s) = A (0, s)) ∧
      (∀ u s, F (u, 1, s) = A (1, s)) ∧
      ∀ s, v s = 1 → ∀ t, F (1, t, s) = B (delay t, s) := by
  let w : C(I × I × X, ℝ) :=
    ⟨fun p ↦ 2 * (p.1 : ℝ) * (v p.2.2 : ℝ), by fun_prop⟩
  let q : C(I × I × X, I × X) := ⟨fun p ↦ (delay p.2.1, p.2.2), by fun_prop⟩
  let G (p : I × I × X) := D (clamp (w p) * taper p.2.1, A (q p))
  let H (p : I × I × X) := D (clamp (2 - w p) * taper p.2.1, B (q p))
  let F (p : I × I × X) := if w p ≤ 1 then G p else H p
  have hv (p : I × I × X) (hp : 1 ≤ w p) : v p.2.2 ≠ 0 := by
    intro h
    change 1 ≤ 2 * (p.1 : ℝ) * (v p.2.2 : ℝ) at hp
    rw [h, show ((0 : I) : ℝ) = 0 from rfl, mul_zero] at hp
    exact (not_le.mpr zero_lt_one) hp
  have hclock (r : I × I × X → ℝ) (hr : Continuous r) :
      Continuous fun p ↦ clamp (r p) * taper p.2.1 := by
    apply IsInducing.subtypeVal.continuous_iff.mpr
    exact (continuous_subtypeVal.comp (clamp.continuous.comp hr)).mul
      (continuous_subtypeVal.comp (taper.continuous.comp
        (continuous_fst.comp continuous_snd)))
  have hH : ContinuousOn H {p | 1 ≤ w p} := by
    have h : ContinuousOn (B ∘ q) {p | 1 ≤ w p} :=
      hB.comp q.continuous.continuousOn fun p hp ↦ hv p hp
    exact D.continuous.comp_continuousOn
      ((hclock (fun p ↦ 2 - w p) (continuous_const.sub w.continuous)).continuousOn.prodMk h)
  have hF : Continuous F := by
    have hG : Continuous G := D.continuous.comp ((hclock w w.continuous).prodMk
      (A.continuous.comp q.continuous))
    refine continuous_if_le w.continuous continuous_const hG.continuousOn hH ?_
    intro p hp
    have h := hv p hp.ge
    have hq : q p = (delay p.2.1, p.2.2) := rfl
    unfold G H
    rw [hp, clamp_one le_rfl, clamp_one (by norm_num : (1 : ℝ) ≤ 2 - 1), one_mul, hq]
    rcases delay_cases p.2.1 with he' | he' | he'
    · rw [he', (he _ h).1]
    · rw [he', (he _ h).2]
    rw [he', hc _ h]
  refine ⟨⟨F, hF⟩, ?_, ?_, ?_, ?_⟩
  · intro t s
    have hz : w (0, t, s) = 0 := by change 2 * (0 : ℝ) * _ = _; ring
    change F (0, t, s) = _
    simp only [F, hz, zero_le_one, ite_true, G, clamp_zero le_rfl, zero_mul, h₀]
    rfl
  · intro u s
    change F (u, 0, s) = _
    have hq : q (u, 0, s) = (0, s) := Prod.ext delay_zero rfl
    unfold F
    split
    · simp only [G, taper_zero, mul_zero, h₀, hq]
    · rename_i h
      simp only [H, taper_zero, mul_zero, h₀, hq, (he _ (hv _ (not_le.mp h).le)).1]
  · intro u s
    change F (u, 1, s) = _
    have hq : q (u, 1, s) = (1, s) := Prod.ext delay_one rfl
    unfold F
    split
    · simp only [G, taper_one, mul_zero, h₀, hq]
    · rename_i h
      simp only [H, taper_one, mul_zero, h₀, hq, (he _ (hv _ (not_le.mp h).le)).2]
  · intro s hs t
    have hw : w (1, t, s) = 2 := by
      change 2 * (1 : ℝ) * (v s : ℝ) = _
      rw [hs]
      norm_num
    change F (1, t, s) = _
    simp only [F, hw, ite_eq_right one_lt_two.not_ge, H, sub_self, clamp_zero le_rfl,
      zero_mul, h₀]
    rfl

end TopologyByExample.FixedPointIndex
