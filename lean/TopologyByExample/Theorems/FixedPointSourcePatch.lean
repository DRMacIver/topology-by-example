/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChart
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Piecewise

/-!
# Local interpolation of a map in a chart

An open set in the source maps into a closed coordinate cube.
Use a continuous cutoff on that source to install a new map on an
inner closed set, keeping the original map off the open set and
interpolating in the chart throughout the transition region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {Y X : Type} [TopologicalSpace Y] [NormalSpace Y]
  [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- Replace a map on a closed part of its domain, interpolating in
coordinates within an open neighbourhood. Any point where the two
coordinate values agree retains its original value. -/
theorem patch_in_source {e : V → X} (he : IsOpenEmbedding e)
    {w : X → V} (hw : Continuous w) (hw' : ∀ x ∈ closedBall 0 1, w (e x) = x)
    {f : Y → X} (hf : Continuous f) {p : Y → V} (hp : Continuous p)
    {T W : Set Y} (ht : IsClosed T) (ho : IsOpen W) (hs : T ⊆ W)
    (hsub : MapsTo f W (e '' closedBall 0 1)) :
    ∃ g : Y → X, Continuous g ∧ (∀ y ∉ W, g y = f y) ∧ (∀ y ∈ T, g y = e (p y)) ∧
      ∀ y ∈ W, ∃ z, g y = e z ∧ dist z (w (f y)) ≤ dist (p y) (w (f y)) := by
  classical
  obtain ⟨β, h₀, h₁, hb⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl ht
    (disjoint_left.mpr fun _ h h' ↦ h (hs h'))
  let u (y : Y) := w (f y) + β y • (p y - w (f y))
  have hu : Continuous u := by unfold u; fun_prop
  have hn : closure W ⊆ f ⁻¹' (e '' closedBall 0 1) := closure_minimal hsub
    (((isCompact_closedBall _ _).image he.continuous).isClosed.preimage hf)
  have hfront (y) (hy : y ∈ frontier W) : e (u y) = f y := by
    rw [ho.frontier_eq] at hy
    obtain ⟨z, hz, heq⟩ := hn hy.1
    have hβ : β y = 0 := h₀ hy.2
    simp [u, hβ, ← heq, hw' z hz]
  refine ⟨W.piecewise (e ∘ u) f, (he.continuous.comp hu).piecewise hfront hf,
    fun y hy ↦ piecewise_eq_of_notMem _ _ _ hy, fun y hy ↦ ?_, fun y hy ↦ ?_⟩
  · simp [hs hy, u, show β y = 1 from h₁ hy]
  · refine ⟨u y, by simp [hy], ?_⟩
    unfold u
    rw [dist_eq_norm, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (hb y).1]
    exact mul_le_of_le_one_left (norm_nonneg _) (hb y).2

end TopologyByExample.FixedPointIndex
