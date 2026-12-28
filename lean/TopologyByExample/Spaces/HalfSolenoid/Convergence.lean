/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.CircleMaps

/-!
# The adjusted solenoid points converge back to the base

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

variable {u : ℕ → ℕ} {a : ℕ → M} {x : M} {b : ℕ → Pair} {p : Pair}

theorem late_coord (hu : Tendsto u atTop atTop) (ha : Tendsto a atTop (𝓝 x)) :
    Tendsto (fun n ↦ ArcFibres.coord (u n + 1) (a n)) atTop (𝓝 (ArcFibres.height x)) := by
  apply (ArcFibres.height_continuous.continuousAt.tendsto.comp ha).congr_dist
  refine squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ ?_) (margin_zero.comp hu)
  rw [dist_comm]
  exact ArcFibres.dist_height _ _

theorem tendsto_approx (hu : Tendsto u atTop atTop) (ha : Tendsto a atTop (𝓝 x)) :
    Tendsto (fun n ↦ approx (u n) (a n)) atTop (𝓝 (ArcFibres.height x)) := by
  have h := margin_zero.comp hu
  have h₁ := (continuous_subtypeVal.continuousAt.tendsto.comp (late_coord hu ha)).sub h
  have h₂ := tendsto_const_nhds (x := (1 : ℝ)) |>.sub (h.const_mul 2)
  have h' := h₁.div h₂ (by norm_num)
  have hc : Continuous ArcFibres.clamp := continuous_projIcc (h := zero_le_one)
  simpa only [mul_zero, sub_zero, div_one, ArcFibres.clamp_self, comp_def, Pi.div_apply, approx]
    using hc.continuousAt.tendsto.comp h'

theorem tendsto_adjust (hu : Tendsto u atTop atTop) (hb : Tendsto b atTop (𝓝 p)) :
    Tendsto (fun n ↦ adjust (u n) (b n)) atTop (𝓝 (base p)) := by
  have h := tendsto_approx hu (continuous_point.continuousAt.tendsto.comp hb)
  have h' := (continuous_subtypeVal.continuousAt.tendsto.comp h).sub
    ((continuous_subtypeVal.comp continuous_ht).continuousAt.tendsto.comp hb)
  have he := (continuous_base.continuousAt.tendsto.comp hb).mul
    (continuous_turn.continuousAt.tendsto.comp h')
  simpa only [ht, sub_self, turn_zero, mul_one, comp_def, adjust] using he

end TopologyByExample.HalfSolenoid
