/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Scale
public import TopologyByExample.Spaces.SierpinskiDensity

/-!
# Thick neighbourhoods and simultaneous finite products

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.DensityPowers

open BooleanSierpinski

variable {X : Type} [TopologicalSpace X] {e : X → ℝ}

/-- Each neighbourhood admits an ordinary open set accepted at its
centre whose ordinary closure pulls back inside the neighbourhood. -/
def Supported (e : X → ℝ) : Prop :=
  ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V : Set ℝ, IsOpen V ∧
    V ∈ point (e x) ∧ e ⁻¹' closure V ⊆ U

/-- The same description holds on finite products using rectangles. -/
theorem Supported.power (h : Supported e) {n : ℕ} {U : Set (Fin n → X)}
    (ho : IsOpen U) {t : Fin n → X} (ht : t ∈ U) :
    ∃ V : Fin n → Set ℝ, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ∈ point (e (t i))) ∧
      ∀ z, (∀ i, e (z i) ∈ closure (V i)) → z ∈ U := by
  obtain ⟨W, hw, hs⟩ := isOpen_pi_iff'.mp ho t ht
  choose V hv hm hr using fun i ↦ h _ (hw i).1 _ (hw i).2
  exact ⟨V, hv, hm, fun _ hy ↦ hs fun i _ ↦ hr i (hy i)⟩

/-- A quadratic error bound forces acceptance of the interior of
the closed set at the specified point. -/
theorem mem_of_thick {D : Set ℝ} {x : ℝ} (h : SierpinskiDensity.Thick D x) :
    interior D ∈ point x := by
  obtain ⟨C, hc, hC⟩ := h
  have ht : Tendsto (fun r : ℝ ↦ ENNReal.ofReal (C * r)) (𝓝[>] 0) (𝓝 0) := by
    have hh : Continuous (fun r : ℝ ↦ ENNReal.ofReal (C * r)) :=
      ENNReal.continuous_ofReal.comp (continuous_const.mul continuous_id)
    simpa using (hh.continuousAt (x := (0 : ℝ))).mono_left
      (nhdsWithin_le_nhds (s := Ioi 0))
  refine mem_point (Tendsto.mono_left ?_ scale_le)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht
    (Eventually.of_forall fun _ ↦ zero_le) ?_
  filter_upwards [hC, self_mem_nhdsWithin] with r h hr
  change 0 < r at hr
  unfold fraction
  rw [Real.volume_closedBall, ENNReal.div_le_iff (by positivity) ENNReal.ofReal_ne_top,
    ← ENNReal.ofReal_mul (by positivity), inter_comm, ← sdiff_eq]
  apply h.trans
  exact ENNReal.ofReal_le_ofReal (by nlinarith [mul_nonneg hc (sq_nonneg r)])

/-- In particular the ordinary coordinate map of the density
refinement satisfies the neighbourhood condition. -/
theorem supported (s : SierpinskiDensity.System) :
    Supported (SierpinskiDensity.val (s := s)) := by
  intro U ho x hx
  obtain ⟨D, hd, hm, hs⟩ := ho _ hx
  exact ⟨interior D, isOpen_interior, mem_of_thick (hd.2 x.idx hm),
    (preimage_mono (closure_minimal interior_subset hd.1)).trans hs⟩

end TopologyByExample.DensityPowers
