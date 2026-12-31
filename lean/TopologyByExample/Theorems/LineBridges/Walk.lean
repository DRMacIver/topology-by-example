/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Start

/-!
# Homeomorphisms follow the marked rows

The unique continuation of the path from an endpoint forces
a homeomorphism to carry an entire marked row to another in
the same order. Consequently it restricts to the old space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

/-- The image of the first mark determines the whole row, including its bridges. -/
theorem walk (e : D.Space ≃ₜ D.Space) {i j : I}
    (he : e (D.point (i, 0)) = D.point (j, 0)) (n : ℕ) :
    e (D.point (i, n)) = D.point (j, n) ∧ e (D.joint (i, n)) = D.joint (j, n) := by
  induction n with
  | zero =>
    have h := (D.previous (i, 0)).push e.continuous e.injective
    rw [he] at h
    exact ⟨he, D.start j h⟩
  | succ n ih =>
    have h := (D.following (i, n)).symm.push e.continuous e.injective
    rw [ih.2] at h
    have hp : e (D.point (step (i, n))) = D.point (step (j, n)) := by
      rcases D.at_joint h with h' | h'
      · exact (step_ne _ (D.point_injective (e.injective (h'.trans ih.1.symm)))).elim
      exact h'
    have k := (D.previous (step (i, n))).push e.continuous e.injective
    rw [hp] at k
    refine ⟨hp, ?_⟩
    obtain ⟨b, hb, hc | hc⟩ := D.at_base k
    · exact hb.trans (congrArg D.joint (D.distinct hc).symm)
    have eq : b = (j, n) := (step_injective (D.distinct hc)).symm
    subst b
    exact (step_ne _ (D.joint_injective (e.injective (hb.trans ih.2.symm)))).elim

/-- Every self-homeomorphism preserves the open copy of the old space. -/
theorem preserves (e : D.Space ≃ₜ D.Space) (y : Y) :
    ∃ z, e (D.base y) = D.base z := by
  generalize he : e (D.base y) = z
  rcases z with z | ⟨i, n⟩
  · exact ⟨z, rfl⟩
  obtain ⟨j, hj⟩ := D.map_start e.symm i
  have hf := (D.walk e.symm hj n).2
  exact (D.apart y (j, n) ((e.symm_apply_eq.mpr he.symm).symm.trans hf)).elim

/-- The map induced on the old space by a homeomorphism of the enlarged space. -/
def restrict (e : D.Space ≃ₜ D.Space) (y : Y) := (D.preserves e y).choose

theorem restriction (e : D.Space ≃ₜ D.Space) (y : Y) :
    e (D.base y) = D.base (D.restrict e y) := (D.preserves e y).choose_spec

theorem continuous_restrict (e : D.Space ≃ₜ D.Space) : Continuous (D.restrict e) := by
  rw [D.open_base.isEmbedding.continuous_iff]
  have h : D.base ∘ D.restrict e = e ∘ D.base := funext fun y ↦ (D.restriction e y).symm
  rw [h]
  exact e.continuous.comp D.open_base.continuous

end Rows

end TopologyByExample.LineBridges
