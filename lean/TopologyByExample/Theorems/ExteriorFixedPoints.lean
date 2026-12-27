/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Tactic.Linarith

/-!
# Complements of bounded sets lack the fixed-point property

Choose a ray. Send every point further out along that ray than the
bounded set and further out than the point itself. No closedness or
finite-dimensionality is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set NormedSpace

namespace TopologyByExample

/-- In a nontrivial real normed space, the complement of a bounded set
has a continuous self-map increasing the norm everywhere. -/
theorem exists_norm_increasing_of_bounded_compl {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [Nontrivial E] {K : Set E} (hK : Bornology.IsBounded K) :
    ∃ f : ↥(Kᶜ) → ↥(Kᶜ), Continuous f ∧ ∀ x : ↥(Kᶜ), ‖(x : E)‖ < ‖(f x : E)‖ := by
  obtain ⟨z, hz⟩ := exists_ne (0 : E)
  obtain ⟨C, hC⟩ := hK.exists_norm_le
  let R := max 1 C + 1
  have hR : 0 < R := by unfold R; linarith [le_max_left 1 C]
  let f (x : E) := (‖x‖ + R) • normalize z
  have he (x : E) : ‖f x‖ = ‖x‖ + R := by
    unfold f
    rw [norm_smul, norm_normalize hz, mul_one,
      Real.norm_of_nonneg (add_nonneg (norm_nonneg _) hR.le)]
  have hm (x : E) : f x ∈ Kᶜ := by
    intro hx
    have h := hC _ hx
    rw [he] at h
    unfold R at h
    linarith [le_max_right 1 C, norm_nonneg x]
  have hf : Continuous f := (continuous_norm.add continuous_const).smul continuous_const
  refine ⟨fun x ↦ ⟨f x, hm x⟩, (hf.comp continuous_subtypeVal).subtype_mk _, fun x ↦ ?_⟩
  change ‖(x : E)‖ < ‖f x‖
  rw [he]
  exact lt_add_of_pos_right _ hR

/-- The complement of any bounded set admits a fixed-point-free self-map. -/
theorem not_fixedPointProperty_compl_of_isBounded {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [Nontrivial E] {K : Set E} (hK : Bornology.IsBounded K) :
    ¬FixedPointProperty (Kᶜ : Set E) := by
  intro h
  obtain ⟨f, hf, hlt⟩ := exists_norm_increasing_of_bounded_compl hK
  obtain ⟨x, hx⟩ := h.out f hf
  exact (hlt x).ne (by rw [hx])

end TopologyByExample
