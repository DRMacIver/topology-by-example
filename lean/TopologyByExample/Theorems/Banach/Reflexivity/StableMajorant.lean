/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability

/-!
# Ultralimits of sums with square-summable majorants

If each row of a real array is dominated by the product of a fixed
ℓ² vector and a member of a bounded family in ℓ², ultralimits commute
with the row sums. Divide by the fixed vector and take a weak limit
in the Hilbert space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology
open scoped InnerProductSpace
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach

variable {ι I : Type*} {B : ℝ}

private theorem exists_factor_of_abs_le (a b : lp (fun _ : ι ↦ ℝ) 2) (c : ι → ℝ)
    (h : ∀ j, |c j| ≤ |a j| * |b j|) :
    ∃ d : lp (fun _ : ι ↦ ℝ) 2, ‖d‖ ≤ ‖b‖ ∧ ∀ j, c j = a j * d j := by
  let f (j : ι) := c j / a j
  have hf (j : ι) : ‖f j‖ ≤ ‖b j‖ := by
    simp only [f, Real.norm_eq_abs, abs_div]
    by_cases ha : a j = 0
    · simp [ha]
    · exact (div_le_iff₀ (abs_pos.mpr ha)).mpr ((h j).trans_eq (mul_comm _ _))
  let d : lp (fun _ : ι ↦ ℝ) 2 := ⟨f, (lp.memℓp b).mono' hf⟩
  refine ⟨d, lp.norm_mono (by norm_num) hf, fun j ↦ ?_⟩
  change c j = a j * (c j / a j)
  by_cases ha : a j = 0
  · have hz := h j
    simp [ha] at hz
    simp [ha, hz]
  · exact (mul_div_cancel₀ _ ha).symm

/-- The coordinatewise ultralimit of a bounded family in ℓ² is again in ℓ². -/
theorem exists_tendsto_lp_two (p : Ultrafilter I) (b : I → lp (fun _ : ι ↦ ℝ) 2)
    (hb : ∀ i, ‖b i‖ ≤ B) :
    ∃ d : lp (fun _ : ι ↦ ℝ) 2, ‖d‖ ≤ B ∧
      ∀ j, Tendsto (fun i ↦ b i j) p (𝓝 (d j)) := by
  obtain ⟨d, hd, ht⟩ := exists_forall_tendsto_dual (isReflexive_hilbert _) p b hb
  exact ⟨d, hd, fun j ↦ ht (lp.evalCLM ℝ _ _ j)⟩

/-- Ultralimits commute with sums dominated by a product of a fixed ℓ² vector
and a bounded family of ℓ² vectors. -/
theorem tendsto_tsum_of_lp_two (p : Ultrafilter I) (a : lp (fun _ : ι ↦ ℝ) 2)
    (b : I → lp (fun _ : ι ↦ ℝ) 2) (hb : ∀ i, ‖b i‖ ≤ B)
    (c : I → ι → ℝ) (h : ∀ i j, |c i j| ≤ |a j| * |b i j|) :
    Tendsto (fun i ↦ ∑' j, c i j) p
      (𝓝 (∑' j, limUnder p.toFilter fun i ↦ c i j)) := by
  choose d hd he using fun i ↦ exists_factor_of_abs_le a (b i) (c i) (h i)
  obtain ⟨w, -, ht⟩ := exists_forall_tendsto_dual (isReflexive_hilbert _) p d
    (fun i ↦ (hd i).trans (hb i))
  have ht' (j : ι) : Tendsto (fun i ↦ d i j) p (𝓝 (w j)) := ht (lp.evalCLM ℝ _ _ j)
  have hl (j : ι) : limUnder p.toFilter (fun i ↦ c i j) = a j * w j := by
    simp only [he]
    exact ((ht' j).const_mul _).limUnder_eq
  simp only [hl]
  simp only [he]
  have hi : Tendsto (fun i ↦ ⟪a, d i⟫_ℝ) p (𝓝 ⟪a, w⟫_ℝ) := ht (innerSL ℝ a)
  simpa only [lp.inner_eq_tsum, Real.inner_apply] using hi

end TopologyByExample.Banach
