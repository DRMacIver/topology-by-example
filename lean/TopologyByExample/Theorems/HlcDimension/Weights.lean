/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Series
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.TypeStar

/-!
# A small series of controlled functions

Choose positive weights of total at most one half. In each series with
one term omitted, the remaining terms still control the superlevels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B : Set X} {𝓑 : Set (Set X)}

/-- A weighted sum bounded by one half, with each term removable while
retaining control of the strict superlevels. -/
theorem weighted {ι : Type*} [Countable ι] {f : ι → X → ℝ} (hf : ∀ i, Bump (f i)) :
    ∃ (w : ι → ℝ) (g : X → ℝ), (∀ i, 0 < w i) ∧ Continuous g ∧
      (∀ x, g x ∈ Icc 0 (1 / 2)) ∧ ∀ i, Controlled fun x ↦ g x - w i * f i x := by
  cases nonempty_encodable ι
  obtain ⟨w, hw, t, ht, ht'⟩ := posSumOfEncodable (one_half_pos : (0 : ℝ) < 1 / 2) ι
  let u (i : ι) (x : X) := w i * f i x
  have hp (i : ι) (x : X) : 0 ≤ u i x := mul_nonneg (hw i).le ((hf i).bound x).1
  have hl (i : ι) (x : X) : u i x ≤ w i :=
    mul_le_of_le_one_right (hw i).le ((hf i).bound x).2
  have hs (x : X) : Summable fun i ↦ u i x :=
    .of_nonneg_of_le (fun i ↦ hp i x) (fun i ↦ hl i x) ht.summable
  have hc (i : ι) : Continuous (u i) := ((hf i).continuous).const_mul _
  have hu (i : ι) : Controlled (u i) := (hf i).controlled.mul (hw i)
  refine ⟨w, fun x ↦ ∑' i, u i x, hw, continuous_tsum hc ht.summable ?_,
    fun x ↦ ⟨tsum_nonneg (fun i ↦ hp i x), ?_⟩, controlled_without hu hp hs⟩
  · intro i x
    rw [Real.norm_of_nonneg (hp i x)]
    exact hl i x
  · exact (hasSum_le (fun i ↦ hl i x) (hs x).hasSum ht).trans ht'

end TopologyByExample.HlcDimension
