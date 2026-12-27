/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith

/-!
# Convex domains avoiding a finite set

After deleting finitely many points other than the origin from the plane,
an open convex neighbourhood of the origin can still reach beyond any
given circle. First choose a direction by avoiding finitely many slopes,
then thicken a compact segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

/-- There are arbitrarily long straight segments from zero avoiding a finite
set of obstacles. -/
theorem exists_segment_avoiding_finite {S : Set ℂ} (hf : S.Finite) (h0 : 0 ∉ S) (R : ℝ) :
    ∃ z : ℂ, R < ‖z‖ ∧ segment ℝ 0 z ⊆ Sᶜ := by
  obtain ⟨t, ht⟩ := (hf.image (fun z ↦ z.im / z.re)).exists_notMem
  let A := |R| + 1
  have ha : 0 < A := by unfold A; positivity
  let z : ℂ := ⟨A, A * t⟩
  have hR : R < z.re := show R < |R| + 1 by linarith [le_abs_self R]
  refine ⟨z, hR.trans_le (Complex.re_le_norm _), ?_⟩
  rw [segment_eq_image]
  rintro _ ⟨b, _, rfl⟩
  simp only [smul_zero, zero_add, mem_compl_iff]
  intro h
  have hb : b ≠ 0 := by
    rintro rfl
    exact h0 (by simpa using h)
  apply ht
  refine ⟨b • z, h, ?_⟩
  change (b • z).im / (b • z).re = t
  rw [Complex.smul_im, Complex.smul_re]
  change b * (A * t) / (b * A) = t
  rw [← mul_assoc, mul_div_cancel_left₀ _ (mul_ne_zero hb ha.ne')]

/-- A convex domain avoiding a finite set may contain zero and a point
of arbitrarily large norm. -/
theorem exists_convex_open_avoiding_finite {S : Set ℂ} (hf : S.Finite) (h0 : 0 ∉ S)
    (R : ℝ) : ∃ U : Set ℂ, IsOpen U ∧ Convex ℝ U ∧ U ⊆ Sᶜ ∧ 0 ∈ U ∧ ∃ z ∈ U, R < ‖z‖ := by
  obtain ⟨z, hz, h⟩ := exists_segment_avoiding_finite hf h0 R
  have hk : IsCompact (segment ℝ 0 z) := by
    rw [segment_eq_image]
    exact isCompact_Icc.image (by fun_prop)
  obtain ⟨δ, hδ, hδ'⟩ := hk.exists_thickening_subset_open hf.isClosed.isOpen_compl h
  exact ⟨_, isOpen_thickening, (convex_segment _ _).thickening δ, hδ',
    self_subset_thickening hδ _ (left_mem_segment _ _ _), z,
    self_subset_thickening hδ _ (right_mem_segment _ _ _), hz⟩

end TopologyByExample
