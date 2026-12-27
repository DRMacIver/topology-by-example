/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveLaws
public import TopologyByExample.Spaces.JonesAdditiveWeights
import Mathlib.Analysis.Calculus.Deriv.Add

/-!
# Controlling motions by analytic increments

The displacement bound controls the horizontal map, its derivative
and the vertical shift uniformly on the line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open BernsteinGroup JonesGraph

/-- The identity motion. -/
noncomputable def Motion.origin : Motion :=
  ⟨AxisMap.refl, contDiff_id, fun _ ↦ 0, continuous_const⟩

/-- Bounds on both increments from one motion to another. -/
structure Step (ε : ℝ) (m e : Motion) : Prop where
  axis : Bound ε (fun x ↦ e.h x - m.h x)
  bias : Bound ε (fun x ↦ e.b x - m.b x)

namespace Step

variable {ε δ : ℝ} {m e d : Motion}

theorem refl (m : Motion) : Step 0 m m :=
  ⟨by simpa using Bound.zero, by simpa using Bound.zero⟩

theorem mono (h : Step ε m e) (hle : ε ≤ δ) : Step δ m e :=
  ⟨h.axis.mono hle, h.bias.mono hle⟩

theorem trans (h : Step ε m e) (k : Step δ e d) : Step (ε + δ) m d :=
  ⟨by simpa only [sub_add_sub_cancel'] using h.axis.add k.axis,
   by simpa only [sub_add_sub_cancel'] using h.bias.add k.bias⟩

theorem slope (h : Step ε m e) (x : ℝ) : |e.h.slope x - m.h.slope x| ≤ ε := by
  have ht := bound_derivative h.axis x
  erw [((e.h.differential x).sub (m.h.differential x)).deriv] at ht
  exact ht

variable {e : ℕ → Motion} {r x : ℕ → ℝ} {y : ℝ}

private theorem near {f g : ℕ → ℝ} (hr : Tendsto r atTop (𝓝 0))
    (hg : Tendsto g atTop (𝓝 y)) (hb : ∀ n, |f n - g n| ≤ r n) :
    Tendsto f atTop (𝓝 y) := by
  have hn : Tendsto (fun n ↦ f n - g n) atTop (𝓝 0) :=
    squeeze_zero_norm (fun n ↦ by simpa only [Real.norm_eq_abs] using hb n) hr
  simpa using hn.add hg

theorem axis_limit (h : ∀ n, Step (r n) m (e n)) (hr : Tendsto r atTop (𝓝 0))
    (hx : Tendsto x atTop (𝓝 y)) :
    Tendsto (fun n ↦ (e n).h (x n)) atTop (𝓝 (m.h y)) :=
  near hr ((m.h.continuous.tendsto y).comp hx) fun n ↦ (h n).axis.abs_le (x n)

theorem slope_limit (h : ∀ n, Step (r n) m (e n)) (hr : Tendsto r atTop (𝓝 0))
    (hx : Tendsto x atTop (𝓝 y)) :
    Tendsto (fun n ↦ (e n).h.slope (x n)) atTop (𝓝 (m.h.slope y)) :=
  near hr ((m.h.continuous_slope.tendsto y).comp hx) fun n ↦ (h n).slope (x n)

theorem bias_limit (h : ∀ n, Step (r n) m (e n)) (hr : Tendsto r atTop (𝓝 0))
    (hx : Tendsto x atTop (𝓝 y)) :
    Tendsto (fun n ↦ (e n).b (x n)) atTop (𝓝 (m.b y)) :=
  near hr ((m.continuous.tendsto y).comp hx) fun n ↦ (h n).bias.abs_le (x n)

end Step

end TopologyByExample.JonesAdditive
