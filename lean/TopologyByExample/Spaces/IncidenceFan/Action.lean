/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceFan.Base

/-!
# Translations of the incidence fan

Translate the base and its leaves together. Rows are permuted, so each
translated neighbourhood of the tip still contains all but finitely many
leaves in each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.IncidenceFan

open Space Spaces.Incidence

private def shift (a : G × G) : Space → Space
  | base x => base ⟨a * x.val⟩
  | leaf x => leaf ⟨a * x.val⟩
  | tip => tip

private theorem continuous_shift (a : G × G) : Continuous (shift a) := by
  refine continuous_def.mpr fun U h ↦ ⟨h.1.preimage (left model.S a).continuous,
    fun x ↦ h.2.1 ⟨a * x.val⟩, fun ht i ↦ ?_⟩
  exact (h.2.2 ht (a.1 * i)).preimage (Equiv.mulLeft a.2).injective.injOn

/-- A translation extends by moving each leaf with its base point and fixing the tip. -/
def move (a : G × G) : Space ≃ₜ Space where
  toFun := shift a
  invFun := shift a⁻¹
  left_inv x := by cases x <;> simp [shift]
  right_inv x := by cases x <;> simp [shift]
  continuous_toFun := continuous_shift a
  continuous_invFun := continuous_shift a⁻¹

@[simp] theorem move_base (a : G × G) (x : X) : move a (base x) = base ⟨a * x.val⟩ := by rfl

@[simp] theorem move_leaf (a : G × G) (x : X) : move a (leaf x) = leaf ⟨a * x.val⟩ := by rfl

@[simp] theorem move_tip (a : G × G) : move a tip = tip := by rfl

/-- The tip, the base identity and the leaf over the identity meet all orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Space := by
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨{tip, base ⟨1⟩, leaf ⟨1⟩}, by simp, fun z ↦ ?_⟩
  cases z with
  | base x => exact ⟨base ⟨1⟩, by simp, move x.val, by simp⟩
  | leaf x => exact ⟨leaf ⟨1⟩, by simp, move x.val, by simp⟩
  | tip => exact ⟨tip, by simp, Homeomorph.refl _, rfl⟩

end TopologyByExample.IncidenceFan
