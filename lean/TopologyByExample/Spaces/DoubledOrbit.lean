/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleStar
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Homeomorphism orbits of the doubled star

Permuting the arms and the two copies independently gives a homeomorphism.
One representative of each kind of position therefore meets every orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.DoubleStar

open Point

private def renameArm (σ : Equiv.Perm ℝ) : Point → Point
  | hub => hub
  | leaf r => leaf (σ r)
  | edge r => edge (σ r)
  | tip r => tip (σ r)

private theorem above_rename (σ : Equiv.Perm ℝ) {p q : Point} :
    Above p q → Above (renameArm σ p) (renameArm σ q) := by
  cases p <;> cases q <;> simp [Above, renameArm]

private def permute (σ : Equiv.Perm ℝ) (τ : Equiv.Perm Bool) : Space ≃ₜ Space where
  toFun x := ⟨renameArm σ x.val, τ x.copy⟩
  invFun x := ⟨renameArm σ.symm x.val, τ.symm x.copy⟩
  left_inv := by rintro ⟨p, i⟩; cases p <;> simp [renameArm]
  right_inv := by rintro ⟨p, i⟩; cases p <;> simp [renameArm]
  continuous_toFun := continuous_def.mpr fun _ hu _ hx _ h ↦ hu _ hx _ (above_rename σ h)
  continuous_invFun := continuous_def.mpr fun _ hu _ hx _ h ↦ hu _ hx _ (above_rename σ.symm h)

/-- A centre, a leaf, an edge and a terminal meet all homeomorphism orbits. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := by
  classical
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨{⟨hub, false⟩, ⟨leaf 0, false⟩, ⟨edge 0, false⟩, ⟨tip 0, false⟩}, by simp, ?_⟩
  rintro ⟨(_ | r | r | r), i⟩
  · refine ⟨⟨hub, false⟩, by simp, permute 1 (Equiv.swap false i), ?_⟩
    simp [permute, renameArm]
  · refine ⟨⟨leaf 0, false⟩, by simp, permute (Equiv.swap 0 r) (Equiv.swap false i), ?_⟩
    simp [permute, renameArm]
  · refine ⟨⟨edge 0, false⟩, by simp, permute (Equiv.swap 0 r) (Equiv.swap false i), ?_⟩
    simp [permute, renameArm]
  · refine ⟨⟨tip 0, false⟩, by simp, permute (Equiv.swap 0 r) (Equiv.swap false i), ?_⟩
    simp [permute, renameArm]

end TopologyByExample.DoubleStar
