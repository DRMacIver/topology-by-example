/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Topology.UniformSpace.UniformConvergence
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Topology.ExtendFrom
import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# Uniform radial limits and continuous extension

In a proper real normed space, continuity up to the unit sphere implies
uniform convergence along radii. Conversely, for a continuous map, uniform
radial convergence gives unrestricted limits and a continuous extension.
Both the unit ball and the exterior of the closed unit ball are covered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Metric Set Topology

namespace TopologyByExample

variable {E Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MetricSpace Y]
    {U : Set E} {f g : E → Y} {l : Filter ℝ}

/-- Radial approach to the unit sphere gives uniform convergence for a
continuous map on a closed set containing the sphere. -/
theorem tendstoUniformlyOn_radial_of_continuousOn [ProperSpace E]
    (hu : IsClosed U) (hs : sphere 0 1 ⊆ U) (hc : ContinuousOn f U)
    (hl : l ≤ 𝓝 1) (hm : ∀ᶠ r in l, MapsTo (fun z ↦ r • z) (sphere 0 1) U) :
    TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ f (r • z)) f l (sphere 0 1) := by
  have hk := (isCompact_closedBall (0 : E) 2).inter_right hu
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  obtain ⟨δ, hδ, huc⟩ := Metric.uniformContinuousOn_iff.mp
    (hk.uniformContinuousOn_of_continuous (hc.mono inter_subset_right)) ε hε
  filter_upwards [hm, hl (ball_mem_nhds 1 hδ), hl (Ioo_mem_nhds zero_lt_one one_lt_two)]
    with r hr hrδ hr'
  intro z hz
  have hnorm := mem_sphere_zero_iff_norm.mp hz
  have hsml : ‖r • z‖ = r := by
    rw [norm_smul, hnorm, mul_one, Real.norm_of_nonneg hr'.1.le]
  refine huc z ⟨?_, hs hz⟩ (r • z) ⟨?_, hr hz⟩ ?_
  · rw [mem_closedBall, dist_zero_right, hnorm]
    exact one_le_two
  · rw [mem_closedBall, dist_zero_right, hsml]
    exact hr'.2.le
  · have hsub : r • z - z = (r - 1) • z := by rw [sub_smul, one_smul]
    rw [dist_comm, dist_eq_norm, hsub, norm_smul, hnorm, mul_one, ← dist_eq_norm]
    exact hrδ

/-- Uniform convergence over directions and continuity at each fixed
radius together give an unrestricted limit at every point of the sphere.
This direction needs no compactness. -/
theorem tendsto_nhdsWithin_of_tendstoUniformlyOn_radial [NeBot l]
    (hc : ContinuousOn f U)
    (hm : ∀ᶠ r in l, MapsTo (fun z ↦ r • z) (sphere 0 1) U)
    (hlim : TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ f (r • z)) g l (sphere 0 1))
    {x : E} (hx : x ∈ sphere 0 1) (hr : Tendsto (fun z ↦ ‖z‖) (𝓝[U] x) l) :
    Tendsto f (𝓝[U] x) (𝓝 (g x)) := by
  have hg : ContinuousOn g (sphere 0 1) :=
    hlim.continuousOn (hm.mono fun r h ↦
      hc.comp (continuous_const.smul continuous_id).continuousOn h).frequently
  have hnorm := mem_sphere_zero_iff_norm.mp hx
  have hx0 : x ≠ 0 := norm_ne_zero_iff.mp (hnorm ▸ one_ne_zero)
  have hnear : ∀ᶠ z in 𝓝[U] x, NormedSpace.normalize z ∈ sphere 0 1 := by
    filter_upwards [mem_nhdsWithin_of_mem_nhds
      (isOpen_compl_singleton.mem_nhds hx0)] with z hz
    exact mem_sphere_zero_iff_norm.mpr (NormedSpace.norm_normalize hz)
  have hdir : Tendsto NormedSpace.normalize (𝓝[U] x) (𝓝[sphere 0 1] x) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, hnear⟩
    have hn : ContinuousAt NormedSpace.normalize x :=
      (continuous_norm.continuousAt.inv₀ (norm_ne_zero_iff.mpr hx0)).smul continuousAt_id
    rw [ContinuousAt, NormedSpace.normalize_eq_self_of_norm_eq_one hnorm] at hn
    exact hn.mono_left nhdsWithin_le_nhds
  have hangle := (hg x hx).tendsto.comp hdir
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hunif := Metric.tendstoUniformlyOn_iff.mp hlim _ (half_pos hε)
  filter_upwards [hnear, Metric.tendsto_nhds.mp hangle _ (half_pos hε),
    hr.eventually hunif] with z hz hang hrad
  have h := hrad _ hz
  rw [NormedSpace.norm_smul_normalize, dist_comm] at h
  exact (dist_triangle _ _ _).trans_lt ((add_lt_add h hang).trans_eq (add_halves ε))

/-- Criterion for a prescribed boundary function on the unit sphere to be
the trace of a continuous extension. The filter selects the side of approach. -/
theorem tendstoUniformlyOn_radial_iff_exists_continuousOn_closure [ProperSpace E] [NeBot l]
    (hc : ContinuousOn f U) (hf : frontier U = sphere 0 1)
    (hl : l ≤ 𝓝 1) (hm : ∀ᶠ r in l, MapsTo (fun z ↦ r • z) (sphere 0 1) U)
    (hr : ∀ x ∈ sphere (0 : E) 1, Tendsto (fun z ↦ ‖z‖) (𝓝[U] x) l) :
    TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ f (r • z)) g l (sphere 0 1) ↔
      ∃ F : E → Y, ContinuousOn F (closure U) ∧ EqOn F f U ∧ EqOn F g (sphere 0 1) := by
  have hs : sphere 0 1 ⊆ closure U := hf ▸ frontier_subset_closure
  constructor
  · intro h
    have ht (x : E) (hx : x ∈ sphere 0 1) :=
      tendsto_nhdsWithin_of_tendstoUniformlyOn_radial hc hm h hx (hr x hx)
    refine ⟨extendFrom U f, continuousOn_extendFrom Subset.rfl ?_, extendFrom_extends hc,
      fun x hx ↦ extendFrom_eq (hs hx) (ht x hx)⟩
    intro x hx
    by_cases hxu : x ∈ U
    · exact ⟨f x, hc x hxu⟩
    · exact ⟨g x, ht x (hf ▸ (show x ∈ frontier U from
        ⟨hx, fun hi ↦ hxu (interior_subset hi)⟩))⟩
  · rintro ⟨F, hF, hU, hS⟩
    have h := tendstoUniformlyOn_radial_of_continuousOn isClosed_closure hs hF hl
      (hm.mono fun _ h ↦ h.mono_right subset_closure)
    exact (h.congr_right hS).congr (hm.mono fun _ h _ hz ↦ hU (h hz))

omit [NormedSpace ℝ E] in
/-- The open exterior in norm coordinates. -/
theorem setOf_one_lt_norm_eq_compl_closedBall :
    {z : E | 1 < ‖z‖} = (closedBall 0 1)ᶜ := by
  ext z
  simp only [mem_ofPred_eq, mem_compl_iff, mem_closedBall, dist_zero_right, not_le]

omit [NormedSpace ℝ E] in
/-- The closed exterior in norm coordinates. -/
theorem setOf_one_le_norm_eq_compl_ball :
    {z : E | 1 ≤ ‖z‖} = (ball 0 1)ᶜ := by
  ext z
  simp only [mem_ofPred_eq, mem_compl_iff, mem_ball, dist_zero_right, not_lt]

/-- The closure of the open exterior of the unit ball. -/
theorem closure_setOf_one_lt_norm :
    closure {z : E | 1 < ‖z‖} = {z | 1 ≤ ‖z‖} := by
  rw [setOf_one_lt_norm_eq_compl_closedBall, closure_compl, interior_closedBall _ one_ne_zero,
    setOf_one_le_norm_eq_compl_ball]

/-- The frontier of the open exterior of the unit ball. -/
theorem frontier_setOf_one_lt_norm :
    frontier {z : E | 1 < ‖z‖} = sphere 0 1 := by
  rw [setOf_one_lt_norm_eq_compl_closedBall, frontier_compl, frontier_closedBall _ one_ne_zero]

/-- A continuous map of the open exterior extends with prescribed trace
exactly when its radial values converge uniformly to that trace from outside. -/
theorem tendstoUniformlyOn_radial_iff_exists_continuousOn_exterior [ProperSpace E]
    (hc : ContinuousOn f {z | 1 < ‖z‖}) :
    TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ f (r • z)) g (𝓝[>] 1) (sphere 0 1) ↔
      ∃ F : E → Y, ContinuousOn F {z | 1 ≤ ‖z‖} ∧ EqOn F f {z | 1 < ‖z‖} ∧
        EqOn F g (sphere 0 1) := by
  rw [← closure_setOf_one_lt_norm]
  refine tendstoUniformlyOn_radial_iff_exists_continuousOn_closure hc frontier_setOf_one_lt_norm
    nhdsWithin_le_nhds ?_ ?_
  · filter_upwards [self_mem_nhdsWithin] with r hr
    intro z hz
    rw [mem_ofPred_eq, norm_smul, mem_sphere_zero_iff_norm.mp hz, mul_one,
      Real.norm_of_nonneg (zero_le_one.trans (le_of_lt hr))]
    exact hr
  · intro x hx
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, self_mem_nhdsWithin⟩
    rw [← mem_sphere_zero_iff_norm.mp hx]
    exact continuous_norm.continuousWithinAt

/-- The corresponding criterion for the unit ball uses radial convergence
from inside. -/
theorem tendstoUniformlyOn_radial_iff_exists_continuousOn_closedBall [ProperSpace E]
    (hc : ContinuousOn f (ball 0 1)) :
    TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ f (r • z)) g (𝓝[<] 1) (sphere 0 1) ↔
      ∃ F : E → Y, ContinuousOn F (closedBall 0 1) ∧ EqOn F f (ball 0 1) ∧
        EqOn F g (sphere 0 1) := by
  rw [← closure_ball _ one_ne_zero]
  refine tendstoUniformlyOn_radial_iff_exists_continuousOn_closure hc (frontier_ball _ one_ne_zero)
    nhdsWithin_le_nhds ?_ ?_
  · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds zero_lt_one)]
      with r hr hr'
    intro z hz
    rw [mem_ball, dist_zero_right, norm_smul, mem_sphere_zero_iff_norm.mp hz, mul_one,
      Real.norm_of_nonneg (le_of_lt hr')]
    exact hr
  · intro x hx
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · rw [← mem_sphere_zero_iff_norm.mp hx]
      exact continuous_norm.continuousWithinAt
    · filter_upwards [self_mem_nhdsWithin] with z hz
      rwa [mem_ball, dist_zero_right] at hz

end TopologyByExample
