/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Rays
public import TopologyByExample.Theorems.Banach.Shrinking.FamilyInverse

/-!
# Homeomorphisms obtained by changing each radius separately

The direction may vary in a noncompact sphere. Uniform control near the
centre is obtained by estimates independent of the direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [Nontrivial E]

/-- Change the radial coordinate on each segment. -/
def radial (T : Tip X E × I → I) (p : X × Disk E) : X × Disk E :=
  ray (tip p) (T (tip p, radius p))

variable {T S : Tip X E × I → I}

omit [TopologicalSpace X] in
theorem radial_ray (hz : ∀ w, T (w, 0) = 0) (w : Tip X E) (s : I) :
    radial T (ray w s) = ray w (T (w, s)) := by
  rw [radial, radius_ray]
  rcases s.property.1.eq_or_lt with h | h
  · have he : s = 0 := Subtype.ext h.symm
    rw [he, hz, hz, ray_zero, ray_zero]
    rfl
  rw [tip_ray w h]

omit [TopologicalSpace X] in
theorem radial_leftInverse (hz : ∀ w, S (w, 0) = 0) (h : ∀ w s, S (w, T (w, s)) = s) :
    Function.LeftInverse (radial S) (radial T) := by
  intro p
  exact (radial_ray hz (tip p) (T (tip p, radius p))).trans (by rw [h, ray_tip])

/-- For continuity at the centres, a locally bounded linear growth
estimate on the new radius is enough. -/
theorem continuous_radial (hc : Continuous T) (hz : ∀ w, T (w, 0) = 0)
    {K : X → ℝ} (hk : Continuous K)
    (hK : ∀ w s, (T (w, s) : ℝ) ≤ K w.1 * (s : ℝ)) : Continuous (radial T) := by
  rw [continuous_iff_continuousAt]
  intro p
  by_cases h : p.2.val = 0
  · have hr : radius p = 0 := Subtype.ext (by change ‖p.2.val‖ = 0; rw [h, norm_zero])
    have ht : Tendsto (fun q : X × Disk E ↦ T (tip q, radius q)) (𝓝 p) (𝓝 0) := by
      rw [tendsto_subtype_rng]
      have hu : Continuous (fun q : X × Disk E ↦ K q.1 * (radius q : ℝ)) :=
        (hk.comp continuous_fst).mul (continuous_subtypeVal.comp continuous_radius)
      have hv := hu.tendsto p
      rw [hr, show ((0 : I) : ℝ) = 0 from rfl, mul_zero] at hv
      exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hv
        (fun q ↦ (T (tip q, radius q)).property.1) (fun q ↦ hK (tip q) (radius q))
    have hp : radial T p = (p.1, centre E) := by rw [radial, hr, hz, ray_zero]; rfl
    rw [ContinuousAt, hp]
    refine continuous_fst.continuousAt.prodMk_nhds ?_
    rw [tendsto_iff_dist_tendsto_zero]
    change Tendsto (fun q ↦ dist (radial T q).2 (centre E)) (𝓝 p) (𝓝 0)
    simp only [radial, dist_centre, norm_ray]
    exact tendsto_subtype_rng.mp ht
  have ht := continuousAt_tip h
  exact continuous_ray.continuousAt.comp
    (ht.prodMk_nhds (hc.continuousAt.comp (ht.prodMk_nhds continuous_radius.continuousAt)))

end TopologyByExample.Banach.Shrinking
