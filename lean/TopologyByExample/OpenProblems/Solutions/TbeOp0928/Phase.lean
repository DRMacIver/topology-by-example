/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Block

/-!
# Phase coordinates on the boundary triangle

Identify the three successive unit edges with equal arcs of the circle.
The equivalence of the phase and the weight coordinates covers shared
vertices, including the seam between the third and the first edges.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

open Knaster54.Winding hiding L

/-- Radians per unit of the ray parameter. -/
def step : ℝ := 2 * Real.pi / 3

theorem step_pos : 0 < step := by unfold step; positivity

theorem step_three : step * 3 = 2 * Real.pi := by unfold step; ring

/-- Angular coordinate of a point on an edge of the triangle. -/
def phase (i : L) (u : unitInterval) : Phase := ((step * (i.val + u) : ℝ) : Phase)

theorem phase_nat (k : ℕ) (u : unitInterval) :
    phase (k : L) u = ((step * (k + u) : ℝ) : Phase) := by
  have he : ((k % 3 : ℕ) : ℝ) + 3 * ((k / 3 : ℕ) : ℝ) = k := by
    exact_mod_cast Nat.mod_add_div k 3
  have h : step * ((k : ℝ) + u) =
      step * (((k % 3 : ℕ) : ℝ) + u) + (k / 3 : ℕ) • (2 * Real.pi) := by
    conv_lhs => rw [← he]
    rw [nsmul_eq_mul, ← step_three]
    ring
  unfold phase L
  rw [Fin.val_natCast, h, AddCircle.coe_add, AddCircle.coe_nsmul, AddCircle.coe_period,
    smul_zero, add_zero]

private theorem phase_inj {s t : ℝ} (hs : s ∈ Ico (0 : ℝ) 3) (ht : t ∈ Ico (0 : ℝ) 3)
    (h : ((step * s : ℝ) : Phase) = ((step * t : ℝ) : Phase)) : s = t := by
  have : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
  have hm (w : ℝ) (hw : w ∈ Ico (0 : ℝ) 3) : step * w ∈ Ico 0 (0 + 2 * Real.pi) := by
    rw [zero_add, ← step_three]
    exact ⟨mul_nonneg step_pos.le hw.1, mul_lt_mul_of_pos_left hw.2 step_pos⟩
  exact mul_left_cancel₀ step_pos.ne'
    ((AddCircle.coe_eq_coe_iff_of_mem_Ico (hm s hs) (hm t ht)).mp h)

private theorem phase_interval {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 3) (ht : t ∈ Icc (0 : ℝ) 3) :
    ((step * s : ℝ) : Phase) = ((step * t : ℝ) : Phase) ↔
      s = t ∨ (s = 0 ∧ t = 3) ∨ (s = 3 ∧ t = 0) := by
  have he : ((step * 3 : ℝ) : Phase) = ((step * 0 : ℝ) : Phase) := by
    rw [step_three, AddCircle.coe_period, mul_zero, AddCircle.coe_zero]
  have h0 : (0 : ℝ) ∈ Ico (0 : ℝ) 3 := by norm_num
  constructor
  · intro h
    rcases hs.2.eq_or_lt with h' | h' <;> rcases ht.2.eq_or_lt with k | k
    · exact Or.inl (h'.trans k.symm)
    · exact Or.inr (Or.inr ⟨h', phase_inj ⟨ht.1, k⟩ h0 (h.symm.trans (h' ▸ he))⟩)
    · exact Or.inr (Or.inl ⟨phase_inj ⟨hs.1, h'⟩ h0 (h.trans (k ▸ he)), k⟩)
    · exact Or.inl (phase_inj ⟨hs.1, h'⟩ ⟨ht.1, k⟩ h)
  · rintro (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · exact he.symm
    · exact he

private theorem weights_iff (i j : L) (u v : unitInterval) :
    weights i u = weights j v ↔
      (i.val : ℝ) + u = j.val + (v : ℝ) ∨
        ((i.val : ℝ) + u = 0 ∧ (j.val : ℝ) + v = 3) ∨
        ((i.val : ℝ) + u = 3 ∧ (j.val : ℝ) + v = 0) := by
  have h0 := u.property.1
  have h1 := u.property.2
  have k0 := v.property.1
  have k1 := v.property.2
  have hu : u = 0 ↔ (u : ℝ) = 0 := Subtype.ext_iff
  have hv : v = 0 ↔ (v : ℝ) = 0 := Subtype.ext_iff
  fin_cases i <;> fin_cases j <;>
    norm_num [weights, arm, funext_iff, L, Fin.forall_fin_succ, Pi.single_apply] <;>
    grind

theorem phase_eq_iff (i j : L) (u v : unitInterval) :
    phase i u = phase j v ↔ weights i u = weights j v := by
  have hr (l : L) (x : unitInterval) : (l.val : ℝ) + x ∈ Icc (0 : ℝ) 3 := by
    have hl : (l.val : ℝ) ≤ 2 := by exact_mod_cast Nat.le_of_lt_succ l.isLt
    exact ⟨add_nonneg (Nat.cast_nonneg _) x.property.1, by linarith [x.property.2]⟩
  exact (phase_interval (hr i u) (hr j v)).trans (weights_iff i j u v).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
