/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierArcBoundary
public import TopologyByExample.Theorems.PlaneTopology.FrontierDeletion
public import TopologyByExample.Theorems.PlaneTopology.FrontierTrace
public import TopologyByExample.Theorems.PlaneTopology.FrontierFibres
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Cut points and the fibres of conformal extensions

Let a conformal map from either the disc or its exterior extend continuously
to the circle. In the exterior case suppose also that it tends to infinity
at infinity. A point of the target frontier is a cut point of the omitted
set exactly when at least two points of the circle map to it. Thus the
absence of cut points is equivalent to having a Jordan frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti Topology

namespace TopologyByExample

variable {K : Set ℂ} {F : ℂ → ℂ} {c p : ℂ} {r : ℝ}

/-- A closed conformal parametrisation of a regular open set with
circular frontier maps that frontier onto the full boundary of its
image. Every fibre has empty relative interior there. -/
theorem image_frontier_eq_and_dense_sdiff_preimage_of_spherical_frontier
    {D : Set ℂ} (ho : IsOpen D)
    (hreg : interior (closure D) ⊆ D) (hs : frontier D ⊆ sphere c r)
    (hc : ContinuousOn F (closure D)) (hd : DifferentiableOn ℂ F D)
    (hb : BijOn F D Kᶜ) (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A)) :
    IsClosed K ∧ F '' frontier D = frontier K ∧
      ∀ p ∈ K, frontier D ⊆ closure (frontier D \ F ⁻¹' {p}) := by
  have hop (V : Set ℂ) (hv : V ⊆ D) (hvo : IsOpen V) : IsOpen (F '' V) :=
    isOpen_image_of_differentiableOn_of_injOn hvo (hd.mono hv) (hb.injOn.mono hv)
  have hk : IsClosed K := isOpen_compl_iff.mp (hb.image_eq ▸ hop _ Subset.rfl ho)
  have hm := image_frontier_eq_of_isClosed_image_closure ho hb.injOn hop hc (fun _ _ ↦ rfl)
    (hproper _ Subset.rfl isClosed_closure)
  rw [hb.image_eq, frontier_compl] at hm
  refine ⟨hk, hm, fun p hp ↦ ?_⟩
  exact frontier_subset_closure_sdiff_preimage_of_differentiableOn ho hreg hs hc hd
    (p := p) (by rw [hb.image_eq]; exact not_not.mpr hp)

/-- A holomorphic parametrisation from a regular open domain with circular
frontier detects cut points of its omitted set, provided the extension
is a closed map. -/
theorem isPreconnected_sdiff_singleton_iff_existsUnique_of_spherical_frontier
    {D : Set ℂ} (ho : IsOpen D) (hu : IsPreconnected D)
    (hreg : interior (closure D) ⊆ D) (hs : frontier D = sphere c r) (hr : 0 < r)
    (hc : ContinuousOn F (closure D)) (hd : DifferentiableOn ℂ F D)
    (hb : BijOn F D Kᶜ) (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hp : p ∈ frontier K) :
    IsPreconnected (K \ {p}) ↔ ∃! z, z ∈ sphere c r ∧ F z = p := by
  obtain ⟨hk, hm, hden⟩ := image_frontier_eq_and_dense_sdiff_preimage_of_spherical_frontier
    ho hreg hs.le hc hd hb hproper
  have hj : IsJordanCurve (frontier D) := hs.symm ▸ isJordanCurve_sphere c hr
  have h := isPreconnected_sdiff_singleton_iff_existsUnique_of_jordan_frontier
    hu hj hc hproper hk hb hm hp (hden p (hk.frontier_subset hp))
  rwa [hs] at h

/-- A conformal disc map extending continuously to the boundary has a
single preimage on the circle for each non-cut point of its omitted set,
and multiple preimages for each cut point on the frontier. -/
theorem isPreconnected_sdiff_singleton_iff_existsUnique_disc_value
    (hr : 0 < r) (hc : ContinuousOn F (closedBall c r))
    (hd : DifferentiableOn ℂ F (ball c r)) (hb : BijOn F (ball c r) Kᶜ)
    (hp : p ∈ frontier K) :
    IsPreconnected (K \ {p}) ↔ ∃! z, z ∈ sphere c r ∧ F z = p := by
  rw [← closure_ball _ hr.ne'] at hc
  refine isPreconnected_sdiff_singleton_iff_existsUnique_of_spherical_frontier isOpen_ball
    (convex_ball _ _).isPreconnected ?_ (frontier_ball _ hr.ne') hr hc hd hb ?_ hp
  · rw [closure_ball _ hr.ne', interior_closedBall _ hr.ne']
  · intro A ha hca
    exact ((isBounded_ball.isCompact_closure.of_isClosed_subset hca ha).image_of_continuousOn
      (hc.mono ha)).isClosed

/-- The cut-point criterion for the omitted set of a conformal exterior
parametrisation fixing infinity and continuous up to the circle. -/
theorem isPreconnected_sdiff_singleton_iff_existsUnique_exterior_value
    (hc : ContinuousOn F {z | 1 ≤ ‖z‖})
    (hd : DifferentiableOn ℂ F {z | 1 < ‖z‖}) (hb : BijOn F {z | 1 < ‖z‖} Kᶜ)
    (ht : Tendsto F (cobounded ℂ) (cobounded ℂ)) (hp : p ∈ frontier K) :
    IsPreconnected (K \ {p}) ↔ ∃! z, z ∈ sphere 0 1 ∧ F z = p := by
  rw [← closure_setOf_one_lt_norm] at hc
  refine isPreconnected_sdiff_singleton_iff_existsUnique_of_spherical_frontier
    (isOpen_lt continuous_const continuous_norm) isPreconnected_complex_exterior ?_
    frontier_setOf_one_lt_norm
    zero_lt_one hc hd hb (fun _ ha hca ↦
      isClosed_image_of_tendsto_cobounded hca (hc.mono ha) ht) hp
  · rw [closure_setOf_one_lt_norm, setOf_one_le_norm_eq_compl_ball, interior_compl,
      closure_ball _ one_ne_zero, setOf_one_lt_norm_eq_compl_closedBall]

/-- Delete all directions landing at one point. Two remaining directions
are in the same component exactly when their landing points are in the
same component of the punctured compactum. This comparison only requires
the topological properties of the parametrisation. -/
theorem connectedComponentIn_sphere_sdiff_preimage_of_exterior
    (hk : IsClosed K) (hc : ContinuousOn F {z | 1 ≤ ‖z‖})
    (hb : BijOn F {z | 1 < ‖z‖} Kᶜ) (ht : Tendsto F (cobounded ℂ) (cobounded ℂ))
    (hm : MapsTo F (sphere 0 1) K) (hp : p ∈ K)
    {x : ℂ} (hx : x ∈ sphere 0 1 \ F ⁻¹' {p}) :
    connectedComponentIn (sphere 0 1 \ F ⁻¹' {p}) x =
      sphere 0 1 ∩ F ⁻¹' connectedComponentIn (K \ {p}) (F x) := by
  rw [← closure_setOf_one_lt_norm] at hc
  rw [← frontier_setOf_one_lt_norm] at hm hx ⊢
  have : LocallyConnectedSpace (frontier {z : ℂ | 1 < ‖z‖}) := by
    rw [frontier_setOf_one_lt_norm]
    exact (isJordanCurve_sphere _ zero_lt_one).locallyConnectedSpace
  exact connectedComponentIn_frontier_sdiff_preimage isPreconnected_complex_exterior
    (by rw [frontier_setOf_one_lt_norm]; exact isBounded_sphere) hc
    (fun _ ha hca ↦ isClosed_image_of_tendsto_cobounded hca (hc.mono ha) ht)
    hk hb hm hp hx

/-- With a continuous conformal exterior parametrisation, having a Jordan
frontier is equivalent to having no cut points. -/
theorem isJordanCurve_frontier_iff_no_cut_points_of_exterior
    (hk : IsClosed K) (hc : ContinuousOn F {z | 1 ≤ ‖z‖})
    (hd : DifferentiableOn ℂ F {z | 1 < ‖z‖}) (hb : BijOn F {z | 1 < ‖z‖} Kᶜ)
    (ht : Tendsto F (cobounded ℂ) (cobounded ℂ)) :
    IsJordanCurve (frontier K) ↔ ∀ p ∈ K, IsPreconnected (K \ {p}) := by
  constructor
  · intro hj p hp
    exact isPreconnected_sdiff_of_isPreconnected_frontier_sdiff hk
      (singleton_subset_iff.mpr hp) (isConnected_compl_singleton_of_one_lt_rank
        (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) p).isPreconnected
      (hj.isPathConnected_sdiff_singleton p).isConnected.isPreconnected
  · intro h
    have hm := image_sphere_eq_frontier_image_of_continuousOn_exterior
      hd hb.injOn ht hc (fun _ _ ↦ rfl)
    rw [hb.image_eq, frontier_compl] at hm
    rw [← hm]
    apply (isJordanCurve_sphere _ zero_lt_one).image
      (hc.mono (fun _ hz ↦ (mem_sphere_zero_iff_norm.mp hz).ge))
    intro z hz w hw he
    have hp : F w ∈ frontier K := hm ▸ mem_image_of_mem F hw
    exact ((isPreconnected_sdiff_singleton_iff_existsUnique_exterior_value hc hd hb ht hp).mp
      (h _ (hk.frontier_subset hp))).unique ⟨hz, he⟩ ⟨hw, rfl⟩

end TopologyByExample
