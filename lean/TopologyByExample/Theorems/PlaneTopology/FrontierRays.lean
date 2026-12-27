/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierProper
public import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Analysis.Normed.Group.Bounded

/-!
# Properly embedded external rays

For a continuous parametrisation of a closed exterior fixing infinity, each
radial half-line gives a closed embedded ray if the map is injective on the
open exterior and the landing point lies in the omitted set. Different
directions give disjoint open rays, even when their endpoints coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set Topology

namespace TopologyByExample

/-- A continuous injection on a closed subset of a proper metric space
is a closed embedding there if it escapes to infinity. -/
theorem isClosedEmbedding_of_injOn_of_tendsto_cobounded
    {X Y : Type*} [MetricSpace X] [ProperSpace X] [MetricSpace Y]
    {S : Set X} {f : X → Y} (hs : IsClosed S) (hc : ContinuousOn f S)
    (hi : InjOn f S) (ht : Tendsto f (cobounded X) (cobounded Y)) :
    IsClosedEmbedding (fun z : S ↦ f z) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuousOn_iff_continuous_domRestrict.mp hc)
    (fun x y h ↦ Subtype.ext (hi x.property y.property h)) ?_
  intro A ha
  change IsClosed ((f ∘ Subtype.val) '' A)
  rw [image_comp]
  exact isClosed_image_of_tendsto_cobounded (hs.isClosedMap_subtypeVal _ ha)
    (hc.mono (Subtype.coe_image_subset _ _)) ht

variable {E Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : E → Y} {K : Set Y} {ζ η : E}

private theorem norm_ray (hζ : ζ ∈ sphere 0 1) {r : ℝ} (hr : 1 ≤ r) : ‖r • ζ‖ = r := by
  rw [norm_smul, mem_sphere_zero_iff_norm.mp hζ, mul_one,
    Real.norm_of_nonneg (zero_le_one.trans hr)]

private theorem ray_mem_exterior (hζ : ζ ∈ sphere 0 1) {r : ℝ} (hr : 1 < r) :
    r • ζ ∈ {z | 1 < ‖z‖} := by
  rw [mem_ofPred_eq, norm_ray hζ hr.le]
  exact hr

/-- Distinct directions determine disjoint open rays under an injection
on the exterior of the closed unit ball. -/
theorem disjoint_open_rays_of_injOn_exterior
    (hi : InjOn F {z | 1 < ‖z‖}) (hζ : ζ ∈ sphere 0 1) (hη : η ∈ sphere 0 1) (hne : ζ ≠ η) :
    Disjoint ((fun r : ℝ ↦ F (r • ζ)) '' Ioi 1) ((fun r : ℝ ↦ F (r • η)) '' Ioi 1) := by
  rw [disjoint_left]
  rintro _ ⟨r, hr, rfl⟩ ⟨s, hs, he⟩
  have h := hi (ray_mem_exterior hη hs) (ray_mem_exterior hζ hr) he
  have hn := congrArg NormedSpace.normalize h
  rw [NormedSpace.normalize_smul_of_pos (zero_lt_one.trans hs),
    NormedSpace.normalize_smul_of_pos (zero_lt_one.trans hr),
    NormedSpace.normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp hη),
    NormedSpace.normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp hζ)] at hn
  exact hne hn.symm

variable [MetricSpace Y]

/-- An external ray together with its landing point is a closed embedded
copy of the half-line. -/
theorem isClosedEmbedding_ray_of_continuousOn_exterior
    (hc : ContinuousOn F {z | 1 ≤ ‖z‖}) (hb : BijOn F {z | 1 < ‖z‖} Kᶜ)
    (ht : Tendsto F (cobounded E) (cobounded Y)) (hζ : ζ ∈ sphere 0 1) (hland : F ζ ∈ K) :
    IsClosedEmbedding (fun r : Ici (1 : ℝ) ↦ F (r.val • ζ)) := by
  have hne {r s : ℝ} (hr : 1 ≤ r) (hrs : r < s) : F (r • ζ) ≠ F (s • ζ) := by
    have hs := hr.trans_lt hrs
    intro he
    rcases hr.eq_or_lt with heq | hlt
    · rw [← heq, one_smul] at he
      exact hb.mapsTo (ray_mem_exterior hζ hs) (he ▸ hland)
    · have h := congrArg norm (hb.injOn (ray_mem_exterior hζ hlt) (ray_mem_exterior hζ hs) he)
      rw [norm_ray hζ hlt.le, norm_ray hζ hs.le] at h
      exact hrs.ne h
  refine isClosedEmbedding_of_injOn_of_tendsto_cobounded
    (f := fun r : ℝ ↦ F (r • ζ)) isClosed_Ici ?_ ?_ ?_
  · refine hc.comp (continuous_id.smul continuous_const).continuousOn ?_
    intro r hr
    exact (show 1 ≤ ‖r • ζ‖ by rwa [norm_ray hζ hr])
  · intro r hr s hs he
    exact le_antisymm (le_of_not_gt fun h ↦ hne hs h he.symm)
      (le_of_not_gt fun h ↦ hne hr h he)
  · refine ht.comp (f := fun r : ℝ ↦ r • ζ) ?_
    rw [← tendsto_norm_atTop_iff_cobounded]
    simp only [norm_smul, mem_sphere_zero_iff_norm.mp hζ, mul_one]
    exact tendsto_norm_cobounded_atTop

/-- Every boundary point reached by a continuous exterior parametrisation
is accessible by a closed embedded ray which otherwise avoids the compactum. -/
theorem exists_embedded_ray_to_frontier
    (hk : IsClosed K) (hc : ContinuousOn F {z | 1 ≤ ‖z‖}) (hb : BijOn F {z | 1 < ‖z‖} Kᶜ)
    (ht : Tendsto F (cobounded E) (cobounded Y)) (hs : F '' sphere 0 1 = frontier K)
    {p : Y} (hp : p ∈ frontier K) :
    ∃ ζ ∈ sphere (0 : E) 1, F ζ = p ∧
      IsClosedEmbedding (fun r : Ici (1 : ℝ) ↦ F (r.val • ζ)) ∧
      ∀ r : ℝ, 1 < r → F (r • ζ) ∉ K := by
  obtain ⟨ζ, hζ, heq⟩ := (show p ∈ F '' sphere 0 1 by rwa [hs])
  exact ⟨ζ, hζ, heq, isClosedEmbedding_ray_of_continuousOn_exterior hc hb ht hζ
      (heq.symm ▸ hk.frontier_subset hp),
    fun _ hr ↦ hb.mapsTo (ray_mem_exterior hζ hr)⟩

end TopologyByExample
