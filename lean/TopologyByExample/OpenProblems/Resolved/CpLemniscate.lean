/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Powers of the real line condense onto compact spaces

The injective curve `t ↦ (t / (1 + t ^ 4), t ^ 3 / (1 + t ^ 4))` has the same limit, the origin,
at both ends of the line, and it passes through the origin at `t = 0`. Its image is therefore a
compact subset of the plane, a figure eight. So the line has a continuous bijection onto a compact
Hausdorff space, and every power of the line has one onto the corresponding power of the figure
eight.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Lemniscate

/-- The injective parametrisation of a figure eight by the line. -/
noncomputable def eight (t : ℝ) : ℝ × ℝ := (t / (1 + t ^ 4), t ^ 3 / (1 + t ^ 4))

private theorem pos (t : ℝ) : 0 < 1 + t ^ 4 := by positivity

private theorem continuous_eight : Continuous eight := by
  unfold eight
  exact (continuous_id.div (by fun_prop) fun t ↦ (pos t).ne').prodMk
    ((continuous_pow 3).div (by fun_prop) fun t ↦ (pos t).ne')

private theorem injective_eight : Function.Injective eight := by
  intro s t h
  obtain ⟨h1, h2⟩ := Prod.ext_iff.mp h
  simp only [eight] at h1 h2
  rw [div_eq_div_iff (pos s).ne' (pos t).ne'] at h1 h2
  by_cases hs : s = 0
  · subst hs
    simp only [zero_mul] at h1
    rcases mul_eq_zero.mp h1.symm with h | h
    · exact h.symm
    · norm_num at h
  have ht : t ≠ 0 := by
    rintro rfl
    apply hs
    rcases mul_eq_zero.mp (h1.trans (zero_mul _)) with h | h
    · exact h
    · norm_num at h
  have h3 : s ^ 2 = t ^ 2 := by
    have h4 : (s * (1 + t ^ 4)) * (t * t ^ 2) = (s * (1 + t ^ 4)) * (t * s ^ 2) := by
      calc (s * (1 + t ^ 4)) * (t * t ^ 2) = s * (t ^ 3 * (1 + t ^ 4)) := by ring
        _ = (s ^ 3 * (1 + t ^ 4)) * t := by linear_combination t ^ 3 * h1 - t * h2
        _ = _ := by ring
    exact (mul_left_cancel₀ ht (mul_left_cancel₀ (mul_ne_zero hs (pos t).ne') h4)).symm
  have h6 : s ^ 4 = t ^ 4 := by
    calc s ^ 4 = (s ^ 2) ^ 2 := by ring
      _ = (t ^ 2) ^ 2 := by rw [h3]
      _ = t ^ 4 := by ring
  rw [h6] at h1
  exact mul_right_cancel₀ (pos t).ne' h1

private theorem tendsto_eight : Tendsto eight (cocompact ℝ) (𝓝 0) := by
  have h0 : Tendsto (fun t : ℝ ↦ ‖t‖⁻¹) (cocompact ℝ) (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_norm_cocompact_atTop (E := ℝ))
  have key (t : ℝ) : |t| * |t| ≤ 1 + t ^ 4 ∧ |t ^ 3| * |t| ≤ 1 + t ^ 4 := by
    constructor
    · rw [abs_mul_abs_self]
      nlinarith [sq_nonneg (t ^ 2 - 1), sq_nonneg t]
    · rw [← abs_mul, show t ^ 3 * t = t ^ 4 by ring, abs_of_nonneg (by positivity)]
      linarith
  have aux (u : ℝ → ℝ) (hu : u 0 = 0) (h : ∀ t, |u t| * |t| ≤ 1 + t ^ 4) :
      Tendsto (fun t ↦ u t / (1 + t ^ 4)) (cocompact ℝ) (𝓝 0) := by
    refine squeeze_zero_norm (fun t ↦ ?_) h0
    rcases eq_or_ne t 0 with rfl | ht
    · simp [hu]
    · rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_div, abs_of_pos (pos t),
        div_le_iff₀ (pos t), ← div_eq_inv_mul, le_div_iff₀ (abs_pos.mpr ht)]
      exact h t
  exact (aux (fun t ↦ t) rfl fun t ↦ (key t).1).prodMk_nhds
    (aux (fun t ↦ t ^ 3) (by norm_num) fun t ↦ (key t).2)

private theorem isCompact_range_eight : IsCompact (range eight) := by
  let G : OnePoint ℝ → ℝ × ℝ := fun o ↦ o.elim 0 eight
  have hG : Continuous G := by
    refine OnePoint.continuous_iff G |>.mpr ⟨?_, continuous_eight⟩
    rw [coclosedCompact_eq_cocompact]
    exact tendsto_eight
  convert isCompact_range hG
  ext y
  constructor
  · rintro ⟨t, rfl⟩
    exact ⟨(t : OnePoint ℝ), rfl⟩
  · rintro ⟨o, rfl⟩
    induction o using OnePoint.rec with
    | infty => exact ⟨0, by simp [eight, G]⟩
    | coe t => exact ⟨t, rfl⟩

/-- TBE-OP-1433: the space of all functions from `ω₁` to the line has a continuous bijection onto
a compact Hausdorff space. -/
public theorem op1433 : QagtPartQ2.TkachukZfcCpDiscreteOmegaOneCondensesCompact := by
  have : CompactSpace (range eight) := isCompact_iff_compactSpace.mp isCompact_range_eight
  refine ⟨OrdinalCombinatorics.OmegaOne → range eight, inferInstance,
    fun x i ↦ ⟨eight (x i), mem_range_self _⟩, inferInstance, inferInstance, ?_, ?_, ?_⟩
  · exact continuous_pi fun i ↦ (continuous_eight.comp (continuous_apply i)).subtype_mk _
  · intro x y h
    ext i
    exact injective_eight (congrArg Subtype.val (congrFun h i))
  · intro y
    choose t ht using fun i ↦ (y i).property
    exact ⟨t, funext fun i ↦ Subtype.ext (ht i)⟩

end TopologyByExample.OpenProblems.Resolved.Lemniscate
