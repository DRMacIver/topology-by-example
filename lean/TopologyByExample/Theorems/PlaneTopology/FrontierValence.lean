/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierCutPoint
public import TopologyByExample.Theorems.PlaneTopology.FrontierOrder
public import TopologyByExample.Theorems.PlaneTopology.FrontierSectors

/-!
# Component counts and multiplicity of boundary values

For a conformal parametrisation extending continuously to the boundary
circle, deleting a frontier point of the omitted set leaves as many
components as the number of boundary parameters for that point. Both
numbers may be infinite. The theorem applies to the disc and its exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti

namespace TopologyByExample

variable {D K : Set ℂ} {F : ℂ → ℂ} {p c : ℂ} {r : ℝ}

/-- For a closed parametrisation from a domain with Jordan frontier,
a fibre with empty relative interior has as many points as there are
components after deleting its value, with all infinite counts identified. -/
theorem encard_connectedComponentIn_sdiff_singleton_eq_of_jordan_frontier
    {X : Type*} [MetricSpace X] [ProperSpace X] {D : Set X} {F : X → ℂ}
    (hu : IsConnected D) (hj : IsJordanCurve (frontier D))
    (hc : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hb : BijOn F D Kᶜ) (hm : F '' frontier D = frontier K)
    (hp : p ∈ frontier K) (hden : frontier D ⊆ closure (frontier D \ F ⁻¹' {p})) :
    (connectedComponentIn (K \ {p}) '' (K \ {p})).encard =
      (frontier D ∩ F ⁻¹' {p}).encard := by
  have : LocallyConnectedSpace (frontier D) := hj.locallyConnectedSpace
  have hb' := bijOn_connectedComponentIn_frontier_sdiff_preimage hu hj.isCompact.isBounded
    hc hproper hk hb hm (hk.frontier_subset hp)
  rw [← hb'.injOn.encard_image, hb'.image_eq]
  obtain ⟨x, hx, hxp⟩ := (show p ∈ F '' frontier D from hm.symm ▸ hp)
  exact encard_connectedComponentIn_sdiff_of_isJordanCurve hj ⟨x, hx, hxp⟩ hden

/-- For a closed conformal parametrisation from a regular open domain
with circular frontier, deleting a frontier point of the omitted set
leaves one component for each boundary direction attaining that point. -/
theorem encard_connectedComponentIn_sdiff_singleton_eq_of_spherical_frontier
    (ho : IsOpen D) (hu : IsConnected D)
    (hreg : interior (closure D) ⊆ D) (hs : frontier D = sphere c r) (hr : 0 < r)
    (hc : ContinuousOn F (closure D)) (hd : DifferentiableOn ℂ F D)
    (hb : BijOn F D Kᶜ) (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hp : p ∈ frontier K) :
    (connectedComponentIn (K \ {p}) '' (K \ {p})).encard =
      (sphere c r ∩ F ⁻¹' {p}).encard := by
  obtain ⟨hk, hm, hden⟩ := image_frontier_eq_and_dense_sdiff_preimage_of_spherical_frontier
    ho hreg hs.le hc hd hb hproper
  have hj : IsJordanCurve (frontier D) := hs.symm ▸ isJordanCurve_sphere c hr
  rw [← hs]
  exact encard_connectedComponentIn_sdiff_singleton_eq_of_jordan_frontier hu hj hc
    hproper hk hb hm hp (hden p (hk.frontier_subset hp))

/-- For a conformal disc map continuous up to the circle, count the
components after deleting a frontier point of the omitted set by counting
its preimages on the circle. -/
theorem encard_connectedComponentIn_sdiff_singleton_eq_disc_values
    (hr : 0 < r) (hc : ContinuousOn F (closedBall c r))
    (hd : DifferentiableOn ℂ F (ball c r)) (hb : BijOn F (ball c r) Kᶜ)
    (hp : p ∈ frontier K) :
    (connectedComponentIn (K \ {p}) '' (K \ {p})).encard =
      (sphere c r ∩ F ⁻¹' {p}).encard := by
  rw [← closure_ball _ hr.ne'] at hc
  refine encard_connectedComponentIn_sdiff_singleton_eq_of_spherical_frontier isOpen_ball
    ⟨⟨c, mem_ball_self hr⟩, (convex_ball _ _).isPreconnected⟩ ?_
      (frontier_ball _ hr.ne') hr hc hd hb ?_ hp
  · rw [closure_ball _ hr.ne', interior_closedBall _ hr.ne']
  · intro A ha hca
    exact ((isBounded_ball.isCompact_closure.of_isClosed_subset hca ha).image_of_continuousOn
      (hc.mono ha)).isClosed

/-- For a continuous exterior uniformisation fixing infinity, count
components after deletion by counting preimages on the unit circle. -/
theorem encard_connectedComponentIn_sdiff_singleton_eq_exterior_values
    (hc : ContinuousOn F {z | 1 ≤ ‖z‖})
    (hd : DifferentiableOn ℂ F {z | 1 < ‖z‖}) (hb : BijOn F {z | 1 < ‖z‖} Kᶜ)
    (ht : Tendsto F (cobounded ℂ) (cobounded ℂ)) (hp : p ∈ frontier K) :
    (connectedComponentIn (K \ {p}) '' (K \ {p})).encard =
      (sphere 0 1 ∩ F ⁻¹' {p}).encard := by
  rw [← closure_setOf_one_lt_norm] at hc
  refine encard_connectedComponentIn_sdiff_singleton_eq_of_spherical_frontier
    (isOpen_lt continuous_const continuous_norm) ⟨⟨2, by simp⟩, isPreconnected_complex_exterior⟩
    ?_ frontier_setOf_one_lt_norm zero_lt_one hc hd hb
      (fun _ ha hca ↦ isClosed_image_of_tendsto_cobounded hca (hc.mono ha) ht) hp
  rw [closure_setOf_one_lt_norm, setOf_one_le_norm_eq_compl_ball, interior_compl,
    closure_ball _ one_ne_zero, setOf_one_lt_norm_eq_compl_closedBall]

end TopologyByExample
