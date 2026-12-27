/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierLanding
import TopologyByExample.Theorems.PlaneTopology.PlanarRetractFrontier

/-!
# Radial boundary values of exterior charts

An exterior chart is a holomorphic bijection between two exterior
domains, fixing infinity in the limit. For a compact locally connected
target complement the radial boundary values converge uniformly and
parametrise the frontier as a quotient of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Filter Metric Set Topology

namespace TopologyByExample

/-- An exterior uniformisation of the complement of a plane set. -/
structure IsExteriorChart (φ : ℂ → ℂ) (K : Set ℂ) : Prop where
  /-- Holomorphic on the exterior of the unit disc. -/
  diff : DifferentiableOn ℂ φ {z | 1 < ‖z‖}
  /-- Each point outside the compactum is covered once. -/
  bij : BijOn φ {z | 1 < ‖z‖} Kᶜ
  /-- The end at infinity corresponds to infinity. -/
  infinity : Tendsto φ (cobounded ℂ) (cobounded ℂ)

/-- The radial boundary value, used where the radial limit exists. -/
noncomputable def rayLimit (φ : ℂ → ℂ) (z : ℂ) : ℂ :=
  limUnder (𝓝[>] (1 : ℝ)) (fun r ↦ φ (r • z))

/-- The directions of all external rays landing at a point. -/
def landingDirections (φ : ℂ → ℂ) (p : ℂ) : Set ℂ :=
  {z ∈ sphere (0 : ℂ) 1 | Tendsto (fun r : ℝ ↦ φ (r • z)) (𝓝[>] 1) (𝓝 p)}

namespace IsExteriorChart

variable {K : Set ℂ} {φ : ℂ → ℂ}

/-- Uniform convergence on the circle to the radial boundary values. -/
theorem boundary (h : IsExteriorChart φ K) (hk : IsCompact K) [LocallyConnectedSpace K] :
    TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ φ (r • z)) (rayLimit φ)
        (𝓝[>] 1) (sphere 0 1) ∧
      ContinuousOn (rayLimit φ) (sphere 0 1) ∧ rayLimit φ '' sphere 0 1 = frontier K := by
  obtain ⟨F, hF, -, hs, hl⟩ := exists_uniform_landing_of_locallyConnectedSpace hk h.diff
    h.bij.injOn h.bij.image_eq h.infinity
  have he : EqOn (rayLimit φ) F (sphere 0 1) := fun _ hz ↦ (hl.tendsto_at hz).limUnder_eq
  have hc : ContinuousOn F (sphere 0 1) :=
    hF.mono fun _ hz ↦ (mem_sphere_zero_iff_norm.mp hz).ge
  exact ⟨hl.congr_right he.symm, hc.congr he, he.image_eq.trans hs⟩

/-- Every external ray lands at its radial boundary value. -/
theorem tendsto_ray (h : IsExteriorChart φ K) (hk : IsCompact K) [LocallyConnectedSpace K]
    {z : ℂ} (hz : z ∈ sphere (0 : ℂ) 1) :
    Tendsto (fun r : ℝ ↦ φ (r • z)) (𝓝[>] 1) (𝓝 (rayLimit φ z)) :=
  (h.boundary hk).1.tendsto_at hz

/-- Every boundary point is the landing point of a ray and no other point is. -/
theorem nonempty_iff (h : IsExteriorChart φ K) (hk : IsCompact K) [LocallyConnectedSpace K]
    {p : ℂ} : (landingDirections φ p).Nonempty ↔ p ∈ frontier K := by
  rw [← (h.boundary hk).2.2]
  refine ⟨fun ⟨z, hz, hp⟩ ↦ ⟨z, hz, hp.limUnder_eq⟩, ?_⟩
  rintro ⟨z, hz, rfl⟩
  exact ⟨z, hz, h.tendsto_ray hk hz⟩

/-- The boundary is the quotient of the circle that identifies directions
with the same radial limit. -/
theorem exists_quotient (h : IsExteriorChart φ K) (hk : IsCompact K) [LocallyConnectedSpace K] :
    ∃ f : sphere (0 : ℂ) 1 → frontier K, IsQuotientMap f ∧
      ∀ z, (f z : ℂ) = rayLimit φ z := by
  obtain ⟨-, hc, hs⟩ := h.boundary hk
  rw [← hs]
  let f := (sphere (0 : ℂ) 1).imageFactorization (rayLimit φ)
  have : CompactSpace (sphere (0 : ℂ) 1) := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
  exact ⟨f, IsQuotientMap.of_surjective_continuous imageFactorization_surjective
    ((continuousOn_iff_continuous_domRestrict.mp hc).subtype_mk _), fun _ ↦ rfl⟩

/-- The number of directions landing at a frontier point is the number
of components obtained by deleting the point, with infinity allowed. -/
theorem encard_landingDirections (h : IsExteriorChart φ K) (hk : IsCompact K)
    [LocallyConnectedSpace K] {p : ℂ} (hp : p ∈ frontier K) :
    (landingDirections φ p).encard = (connectedComponentIn (K \ {p}) '' (K \ {p})).encard :=
  (encard_connectedComponentIn_sdiff_singleton_eq_external_rays hk h.diff h.bij.injOn
    h.bij.image_eq h.infinity hp).symm

/-- Multiple accesses of order at least three occur only countably often. -/
theorem countable_triple (h : IsExteriorChart φ K) (hk : IsCompact K)
    [LocallyConnectedSpace K] : {p | 2 < (landingDirections φ p).encard}.Countable :=
  countable_setOf_two_lt_encard_external_rays hk h.diff h.bij.injOn h.bij.image_eq h.infinity

end IsExteriorChart

end TopologyByExample
