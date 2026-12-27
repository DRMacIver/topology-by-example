/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Normalize
public import TopologyByExample.Theorems.PlaneTopology.FrontierProper
public import TopologyByExample.Theorems.MonotoneRetractions

/-!
# Retraction along exterior rays

A parametrisation of the complement of a closed set, extending continuously to the
unit sphere and proper at infinity, gives a retraction with connected fibres. On the
closed exterior it sends a ray to its landing point. Several rays may land together.

The argument works for maps from the exterior of the unit ball in any proper real
normed space to any metric space. It does not require the inverse parametrisation to
extend to the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Filter Function Metric NormedSpace Set

namespace TopologyByExample

variable {X Y Z : Type*}

/-- Glue along a possibly non-injective parametrisation. Its images of closed sets
in the parameter domain must be closed, and its image must cover the complement of
the closed piece. -/
theorem continuous_of_closed_cover_image [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] {D : Set X} {K : Set Y} {F : X → Y} {r : Y → Z}
    (hD : IsClosed D) (hK : IsClosed K) (hcov : Kᶜ ⊆ F '' D)
    (hF : ∀ s ⊆ D, IsClosed s → IsClosed (F '' s))
    (hr : ContinuousOn r K) (hcomp : ContinuousOn (r ∘ F) D) : Continuous r := by
  rw [continuous_iff_isClosed]
  intro s hs
  have h : r ⁻¹' s = (K ∩ r ⁻¹' s) ∪ F '' (D ∩ (r ∘ F) ⁻¹' s) := by
    ext y
    constructor
    · intro hy
      by_cases h : y ∈ K
      · exact Or.inl ⟨h, hy⟩
      obtain ⟨x, hx, rfl⟩ := hcov h
      exact Or.inr ⟨x, ⟨hx, hy⟩, rfl⟩
    · rintro (⟨-, hy⟩ | ⟨x, ⟨-, hx⟩, rfl⟩)
      · exact hy
      · exact hx
  rw [h]
  exact (hr.preimage_isClosed_of_isClosed hK hs).union
    (hF _ inter_subset_left (hcomp.preimage_isClosed_of_isClosed hD hs))

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A radius in the closed exterior is a connected set on which normalisation is
constant. -/
theorem exists_radial_segment {x : E} (hx : 1 ≤ ‖x‖) :
    ∃ s : Set E, IsPreconnected s ∧ x ∈ s ∧ normalize x ∈ s ∧
      s ⊆ {w | 1 ≤ ‖w‖} ∧ ∀ w ∈ s, normalize w = normalize x := by
  have hx₀ : x ≠ 0 := norm_pos_iff.mp (zero_lt_one.trans_le hx)
  let f : ℝ → E := fun t ↦ t • normalize x
  have hf : Continuous f := continuous_id.smul continuous_const
  refine ⟨f '' Icc 1 ‖x‖, isPreconnected_Icc.image f hf.continuousOn,
    ⟨‖x‖, right_mem_Icc.mpr hx, norm_smul_normalize x⟩,
    ⟨1, left_mem_Icc.mpr hx, one_smul ℝ _⟩, ?_, ?_⟩
  · rintro _ ⟨t, ht, rfl⟩
    change 1 ≤ ‖t • normalize x‖
    rw [norm_smul, Real.norm_of_nonneg (zero_le_one.trans ht.1), norm_normalize hx₀,
      mul_one]
    exact ht.1
  · rintro _ ⟨t, ht, rfl⟩
    exact (normalize_smul_of_pos (zero_lt_one.trans_le ht.1) _).trans (normalize_normalize x)

/-- A continuous exterior parametrisation proper at infinity gives a monotone
retraction onto the omitted set by collapsing each closed radial ray to its landing
point. Only membership in the omitted set is required of the boundary values. -/
theorem exists_monotoneRetraction_of_exterior [ProperSpace E] [MetricSpace Y]
    {K : Set Y} {F : E → Y} (hK : IsClosed K)
    (hc : ContinuousOn F {x | 1 ≤ ‖x‖}) (hb : BijOn F {x | 1 < ‖x‖} Kᶜ)
    (ht : Tendsto F (cobounded E) (cobounded Y)) (hS : MapsTo F (sphere 0 1) K) :
    ∃ r : Y → Y, IsMonotoneRetraction r K ∧ ∀ x, 1 ≤ ‖x‖ → r (F x) = F (normalize x) := by
  classical
  let D : Set E := {x | 1 ≤ ‖x‖}
  let U : Set E := {x | 1 < ‖x‖}
  have hDU : U ⊆ D := fun x h ↦ (show 1 < ‖x‖ from h).le
  have hD : IsClosed D := isClosed_le continuous_const continuous_norm
  have hns : MapsTo normalize D (sphere 0 1) := by
    intro x hx
    rw [mem_sphere, dist_zero_right]
    exact norm_normalize (norm_pos_iff.mp (zero_lt_one.trans_le hx))
  have hnc : ContinuousOn normalize D :=
    (continuousOn_id.norm.inv₀ (fun _ hx ↦ (zero_lt_one.trans_le hx).ne')).smul continuousOn_id
  let r := fun y ↦ if y ∈ K then y else F (normalize (invFunOn F U y))
  have hfix : ∀ y ∈ K, r y = y := fun _ hy ↦ ite_eq_left hy
  have he : ∀ x ∈ D, r (F x) = F (normalize x) := by
    intro x hx
    rcases (show 1 ≤ ‖x‖ from hx).eq_or_lt with h | h
    · have hs : x ∈ sphere 0 1 := by rwa [mem_sphere, dist_zero_right, eq_comm]
      rw [hfix _ (hS hs), normalize_eq_self_of_norm_eq_one h.symm]
    · dsimp only [r]
      rw [ite_eq_right (show F x ∉ K from hb.mapsTo h), hb.injOn.leftInvOn_invFunOn h]
  have hr : Continuous r := by
    refine continuous_of_closed_cover_image hD hK
      (hb.surjOn.trans (image_mono hDU)) (fun s hs hcl ↦
        isClosed_image_of_tendsto_cobounded hcl (hc.mono hs) ht)
      (continuousOn_id.congr fun y hy ↦ hfix y hy) ?_
    have hn : MapsTo normalize D D := by
      intro x hx
      exact (norm_normalize (norm_pos_iff.mp (zero_lt_one.trans_le hx))).symm.le
    exact (hc.comp hnc hn).congr fun x hx ↦ he x hx
  refine ⟨r, IsMonotoneRetraction.of_join hr ?_ hfix ?_, he⟩
  · intro y
    by_cases hy : y ∈ K
    · rwa [hfix _ hy]
    obtain ⟨x, hx, rfl⟩ := hb.surjOn hy
    rw [he _ (hDU hx)]
    exact hS (hns (hDU hx))
  · intro y hy
    obtain ⟨x, hx, rfl⟩ := hb.surjOn hy
    obtain ⟨s, hs, hxs, hns', hsD, hconst⟩ := exists_radial_segment (hDU hx)
    refine ⟨F '' s, hs.image F (hc.mono hsD), mem_image_of_mem F hxs,
      ⟨normalize x, hns', (he x (hDU hx)).symm⟩, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    rw [he w (hsD hw), he x (hDU hx), hconst w hw]

end TopologyByExample
