/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRetractions
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Topology.Algebra.GroupWithZero

/-!
# Retracting onto a sphere around a missing point

Radial projection retracts a set containing a sphere and avoiding
its centre onto that sphere. A change of ambient coordinates
extends the construction to any image by a homeomorphism.
The antipodal map then obstructs the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric NormedSpace

namespace TopologyByExample

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {X : Type*} [TopologicalSpace X] {K : Set X}

/-- The antipodal map has no fixed points on the unit sphere. -/
theorem not_fixedPointProperty_unit_sphere (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] : ¬FixedPointProperty (sphere (0 : E) 1) := by
  let f (x : sphere (0 : E) 1) : sphere (0 : E) 1 :=
    ⟨-x.val, mem_sphere_zero_iff_norm.mpr ((norm_neg _).trans
      (mem_sphere_zero_iff_norm.mp x.property))⟩
  intro h
  obtain ⟨x, hx⟩ := h.out f (continuous_subtypeVal.neg.subtype_mk _)
  have he : -x.val = x.val := congrArg Subtype.val hx
  have hz : (2 : ℝ) • x.val = 0 := by
    rw [two_smul]
    exact (congrArg (· + x.val) he.symm).trans (neg_add_cancel _)
  have hx₀ := (smul_eq_zero.mp hz).resolve_left two_ne_zero
  have hn := mem_sphere_zero_iff_norm.mp x.property
  rw [hx₀, norm_zero] at hn
  exact zero_ne_one hn

/-- An ambient sphere around a missing point is a retract. -/
theorem exists_retraction_sphere_of_image (e : E ≃ₜ X)
    (hs : e '' sphere 0 1 ⊆ K) (h0 : e 0 ∉ K) :
    ∃ r : C(K, sphere (0 : E) 1), ∃ i : C(sphere (0 : E) 1, K),
      (∀ x, (i x : X) = e x) ∧ ∀ x, r (i x) = x := by
  have hn (x : K) : e.symm x ≠ 0 := by
    intro h
    apply h0
    rw [← h, e.apply_symm_apply]
    exact x.property
  have hc : Continuous fun x : K ↦ e.symm x := e.symm.continuous.comp continuous_subtypeVal
  refine ⟨⟨fun x ↦ ⟨normalize (e.symm x), mem_sphere_zero_iff_norm.mpr (norm_normalize (hn x))⟩,
    ((hc.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (hn x)).smul hc).subtype_mk _⟩,
    ⟨fun x ↦ ⟨e x, hs (mem_image_of_mem _ x.property)⟩,
      (e.continuous.comp continuous_subtypeVal).subtype_mk _⟩, fun _ ↦ rfl, fun x ↦ ?_⟩
  apply Subtype.ext
  change normalize (e.symm (e x)) = x.val
  rw [e.symm_apply_apply]
  exact normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp x.property)

/-- A sphere in ambient coordinates surrounding a missing point rules
out the fixed-point property. -/
theorem not_fixedPointProperty_of_image_sphere (e : E ≃ₜ X)
    (hs : e '' sphere 0 1 ⊆ K) (h0 : e 0 ∉ K) : ¬FixedPointProperty K := by
  intro _
  obtain ⟨r, i, _, hr⟩ := exists_retraction_sphere_of_image e hs h0
  exact not_fixedPointProperty_unit_sphere E (FixedPointProperty.of_retraction r i hr)

end TopologyByExample
