/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.NormedSpace
import Mathlib.Topology.Order.Compact

/-!
# Ultrafilter limits of bounded families of real functionals

A pointwise bounded family of linear forms has pointwise limits along
every ultrafilter. A common norm bound passes to the limiting form.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {ι E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A uniformly bounded ultralimit of real linear forms is a continuous
linear form. The hypotheses do not require bundling continuity in advance. -/
theorem exists_ultralimit_of_bound (U : Ultrafilter ι) (A : ι → E →ₗ[ℝ] ℝ)
    {C : ℝ} (hC : ∀ i x, |A i x| ≤ C * ‖x‖) :
    ∃ L : E →L[ℝ] ℝ, (∀ x, |L x| ≤ C * ‖x‖) ∧
      ∀ x, Tendsto (fun i ↦ A i x) U (𝓝 (L x)) := by
  have h (x : E) : ∃ r : ℝ, |r| ≤ C * ‖x‖ ∧ Tendsto (fun i ↦ A i x) U (𝓝 r) := by
    obtain ⟨r, hr, ht⟩ := (isCompact_Icc (a := -(C * ‖x‖)) (b := C * ‖x‖)).ultrafilter_le_nhds'
      (U.map (fun i ↦ A i x)) (show _ ∈ (Filter.map (fun i ↦ A i x) U) from
        mem_map.mpr (Eventually.of_forall fun i ↦ abs_le.mp (hC i x)))
    exact ⟨r, abs_le.mpr hr, ht⟩
  choose L hL ht using h
  let T : E →ₗ[ℝ] ℝ :=
    { toFun := L
      map_add' := fun x y ↦ tendsto_nhds_unique_of_eventuallyEq (ht (x + y))
        ((ht x).add (ht y)) (Eventually.of_forall fun i ↦ map_add (A i) x y)
      map_smul' := fun a x ↦ tendsto_nhds_unique_of_eventuallyEq (ht (a • x))
        ((ht x).const_smul a) (Eventually.of_forall fun i ↦ map_smul (A i) a x) }
  exact ⟨T.mkContinuous C (fun x ↦ (Real.norm_eq_abs _).trans_le (hL x)), hL, ht⟩

end TopologyByExample.Banach
