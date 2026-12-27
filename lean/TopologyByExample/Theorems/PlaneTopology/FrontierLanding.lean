/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierAngles
public import TopologyByExample.Theorems.PlaneTopology.FrontierCutPoint
public import TopologyByExample.Theorems.PlaneTopology.FrontierExterior
public import TopologyByExample.Theorems.PlaneTopology.FrontierTriple
public import TopologyByExample.Theorems.PlaneTopology.FrontierValence
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Landing of external rays

For a conformal exterior parametrisation fixing infinity, local connectedness
is equivalent to uniform radial convergence. We describe the landing curve
in angle coordinates and show how deletion of a point controls the number
of rays landing there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti Topology
open scoped Real

namespace TopologyByExample

variable {K : Set ℂ}

/-- A conformal exterior parametrisation fixing infinity keeps all three
properties upon changing the function outside the open exterior. -/
theorem exterior_uniformization_of_eqOn {φ F : ℂ → ℂ}
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hb : BijOn φ {z | 1 < ‖z‖} Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ)) (he : EqOn F φ {z | 1 < ‖z‖}) :
    DifferentiableOn ℂ F {z | 1 < ‖z‖} ∧ BijOn F {z | 1 < ‖z‖} Kᶜ ∧
      Tendsto F (cobounded ℂ) (cobounded ℂ) :=
  ⟨hd.congr (fun _ hz ↦ he hz), hb.congr he.symm,
    ht.congr' (he.symm.eventuallyEq_of_mem setOf_one_lt_norm_mem_cobounded)⟩

variable {φ : ℂ → ℂ}

/-- At a boundary point of the omitted locally connected compactum, a
unique external ray lands precisely when deleting that point leaves the
compactum preconnected. Directions are points of the unit circle. -/
theorem isPreconnected_sdiff_singleton_iff_existsUnique_external_ray
    (hK : IsCompact K) [LocallyConnectedSpace K]
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (him : φ '' {z | 1 < ‖z‖} = Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ)) {p : ℂ} (hp : p ∈ frontier K) :
    IsPreconnected (K \ {p}) ↔
      ∃! z, z ∈ sphere (0 : ℂ) 1 ∧ Tendsto (fun r : ℝ ↦ φ (r • z)) (𝓝[>] 1) (𝓝 p) := by
  obtain ⟨F, hF, he, -, hl⟩ := exists_uniform_landing_of_locallyConnectedSpace hK hd hi him ht
  have hb : BijOn φ {z | 1 < ‖z‖} Kᶜ := by rw [← him]; exact hi.bijOn_image
  obtain ⟨hdF, hbF, htF⟩ := exterior_uniformization_of_eqOn hd hb ht he
  rw [isPreconnected_sdiff_singleton_iff_existsUnique_exterior_value hF hdF hbF htF hp]
  refine existsUnique_congr (fun z ↦ and_congr_right fun hz ↦ ?_)
  have h := hl.tendsto_at hz
  exact ⟨fun he ↦ he ▸ h, fun h' ↦ tendsto_nhds_unique h h'⟩

/-- The number of distinct external rays landing at a boundary point
equals the number of components after deleting it. The number may be
infinite, in which case both extended natural cardinalities are infinite. -/
theorem encard_connectedComponentIn_sdiff_singleton_eq_external_rays
    (hK : IsCompact K) [LocallyConnectedSpace K]
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (him : φ '' {z | 1 < ‖z‖} = Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ)) {p : ℂ} (hp : p ∈ frontier K) :
    (connectedComponentIn (K \ {p}) '' (K \ {p})).encard =
      {z ∈ sphere (0 : ℂ) 1 | Tendsto (fun r : ℝ ↦ φ (r • z)) (𝓝[>] 1) (𝓝 p)}.encard := by
  obtain ⟨F, hF, he, -, hl⟩ := exists_uniform_landing_of_locallyConnectedSpace hK hd hi him ht
  have hb : BijOn φ {z | 1 < ‖z‖} Kᶜ := by rw [← him]; exact hi.bijOn_image
  obtain ⟨hdF, hbF, htF⟩ := exterior_uniformization_of_eqOn hd hb ht he
  rw [encard_connectedComponentIn_sdiff_singleton_eq_exterior_values hF hdF hbF htF hp]
  apply congrArg Set.encard
  ext z
  refine and_congr_right fun hz ↦ ?_
  have h := hl.tendsto_at hz
  exact ⟨fun (he : F z = p) ↦ he ▸ h, fun h' ↦ tendsto_nhds_unique h h'⟩

/-- At most countably many points are the landing point of three or
more distinct external rays. This allows infinite landing fibres. -/
theorem countable_setOf_two_lt_encard_external_rays
    (hK : IsCompact K) [LocallyConnectedSpace K]
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (him : φ '' {z | 1 < ‖z‖} = Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ)) :
    {p : ℂ | 2 < {z ∈ sphere (0 : ℂ) 1 |
      Tendsto (fun r : ℝ ↦ φ (r • z)) (𝓝[>] 1) (𝓝 p)}.encard}.Countable := by
  obtain ⟨F, hF, -, hm, hl⟩ := exists_uniform_landing_of_locallyConnectedSpace hK hd hi him ht
  have hpre : IsPreconnected (frontier K) := by
    rw [← hm]
    exact (isJordanCurve_sphere _ zero_lt_one).isConnected.isPreconnected.image _
      (hF.mono (fun _ hz ↦ (mem_sphere_zero_iff_norm.mp hz).ge))
  have hc := isPreconnected_of_frontier_subset hpre Subset.rfl hK.isClosed.frontier_subset
  refine (countable_setOf_two_lt_encard_connectedComponentIn_sdiff_singleton hc).mono ?_
  intro p hp
  rw [Set.mem_ofPred_eq] at hp
  obtain ⟨x, hx, hxp⟩ := encard_pos.mp (lt_of_le_of_lt zero_le hp)
  have he := tendsto_nhds_unique (hl.tendsto_at hx) hxp
  have hf : p ∈ frontier K := by rw [← hm]; exact ⟨x, hx, he⟩
  refine ⟨hK.isClosed.frontier_subset hf, ?_⟩
  rwa [encard_connectedComponentIn_sdiff_singleton_eq_external_rays hK hd hi him ht hf]

/-- External rays of a locally connected compactum land uniformly over
all real angles. One period of the landing map covers the entire boundary. -/
theorem exists_periodic_landing_of_locallyConnectedSpace
    (hK : IsCompact K) [LocallyConnectedSpace K]
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (him : φ '' {z | 1 < ‖z‖} = Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ)) :
    ∃ γ : ℝ → ℂ, Continuous γ ∧ Function.Periodic γ (2 * π) ∧
      γ '' Icc 0 (2 * π) = frontier K ∧
      TendstoUniformly (fun r θ ↦ φ (circleMap 0 r θ)) γ (𝓝[>] 1) := by
  obtain ⟨F, hF, -, hs, hl⟩ := exists_uniform_landing_of_locallyConnectedSpace hK hd hi him ht
  have htF : ContinuousOn F (sphere 0 1) :=
    hF.mono fun _ hz ↦ (mem_sphere_zero_iff_norm.mp hz).ge
  obtain ⟨γ, hγ, hp, hγs, hlim⟩ := exists_periodic_curve_of_tendstoUniformlyOn_radial htF hl
  exact ⟨γ, hγ, hp, hγs.trans hs, hlim⟩

/-- In angle coordinates the uniform landing criterion uses a single
limit, with no additional continuity or surjectivity assumptions. -/
theorem locallyConnectedSpace_iff_exists_tendstoUniformly_circleMap
    (hK : IsCompact K)
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (him : φ '' {z | 1 < ‖z‖} = Kᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ)) :
    LocallyConnectedSpace K ↔
      ∃ γ : ℝ → ℂ, TendstoUniformly (fun r θ ↦ φ (circleMap 0 r θ)) γ (𝓝[>] 1) :=
  (locallyConnectedSpace_iff_tendstoUniformlyOn_radial_exterior hK hd hi him ht).trans
    (exists_tendstoUniformly_circleMap_iff_radial φ _).symm

end TopologyByExample
