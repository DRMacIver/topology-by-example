/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Tactic.Linarith

/-!
# Expansion from a strict derivative

A lower bound for the norm of a strict derivative gives the same
strict lower bound for the ratio of distances in a neighbourhood.
This applies to maps into any normed space over the scalar field.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- If a map has strict derivative of norm larger than a given constant,
its restriction to some open neighbourhood increases all nonzero
distances by a factor greater than that constant. -/
theorem exists_dist_mul_lt_of_hasStrictDerivAt
    {𝕜 E : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {g : 𝕜 → E} {a : E} {x : 𝕜} {C : ℝ} (hg : HasStrictDerivAt g a x) (ha : C < ‖a‖) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ u ∈ U, ∀ v ∈ U, u ≠ v → dist u v * C < dist (g u) (g v) := by
  obtain ⟨b, hb, hb'⟩ := exists_between ha
  have ht := (hasDerivAtFilter_iff_isLittleO.mp hg).bound (sub_pos.mpr hb')
  obtain ⟨A, ha', B, hb'', hab⟩ := mem_nhds_prod_iff.mp ht
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (inter_mem ha' hb'')
  refine ⟨U, ho, hx, fun u h₁ v h₂ hn ↦ ?_⟩
  have h : ‖g u - g v - (u - v) • a‖ ≤ (‖a‖ - b) * ‖u - v‖ :=
    hab (a := (u, v)) ⟨(hu h₁).1, (hu h₂).2⟩
  have he := norm_sub_norm_le ((u - v) • a) (g u - g v)
  rw [norm_sub_rev ((u - v) • a) (g u - g v), norm_smul] at he
  rw [dist_eq_norm, dist_eq_norm]
  exact (mul_lt_mul_of_pos_left hb (norm_pos_iff.mpr (sub_ne_zero.mpr hn))).trans_le
    (by linarith only [he, h])

end TopologyByExample
