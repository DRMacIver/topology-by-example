/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceClopen
public import Mathlib.Topology.DiscreteSubset

/-!
# The closed discrete set of tips and limits

Each tail contains only its own special point, and the remaining
points are in open fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

/-- All tips and all limits. -/
def special : Set M.Space := range tip ∪ range limit

@[simp] theorem tip_special (x : X) : tip x ∈ M.special :=
  Or.inl (mem_range_self _)

@[simp] theorem limit_special (d : Direction X) : limit d ∈ M.special :=
  Or.inr (mem_range_self _)

@[simp] theorem site_special (u : X × ℕ) (a : F) : site u a ∉ M.special := by
  simp [special]

theorem special_closed : IsClosed M.special := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨fun u ↦ ?_, fun x h ↦ (h (M.tip_special x)).elim,
    fun d h ↦ (h (M.limit_special d)).elim⟩
  have h : site u ⁻¹' M.specialᶜ = univ := eq_univ_of_forall (M.site_special u)
  rw [h]
  exact isOpen_univ

theorem special_discrete : IsDiscrete M.special := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ (⟨x, rfl⟩ | ⟨d, rfl⟩)
  · refine ⟨_, (M.row_clopen x 0).2, ?_⟩
    ext p
    cases p <;> simp
  refine ⟨_, (M.ray_clopen d 0).2, ?_⟩
  ext p
  cases p <;> simp

end TopologyByExample.SplitSequences.Data
