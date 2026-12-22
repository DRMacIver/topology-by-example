/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RootedFork
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Homeomorphism orbits of the rooted fork

Every permutation of the shared vertices extends by the identity to an
order automorphism. One shared vertex and the five remaining points
therefore meet all the homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.RootedFork

private def renumber (σ : Equiv.Perm ℕ) : RootedFork → RootedFork
  | shared n => shared (σ n)
  | x => x

private theorem continuous_renumber (σ : Equiv.Perm ℕ) : Continuous (renumber σ) := by
  apply Topology.IsUpperSet.monotone_iff_continuous.mp
  intro x y
  change below x y → below (renumber σ x) (renumber σ y)
  cases x <;> cases y <;> simp [below, renumber]

private def permute (σ : Equiv.Perm ℕ) : RootedFork ≃ₜ RootedFork where
  toFun := renumber σ
  invFun := renumber σ.symm
  left_inv x := by cases x <;> simp [renumber]
  right_inv x := by cases x <;> simp [renumber]
  continuous_toFun := continuous_renumber _
  continuous_invFun := continuous_renumber _

/-- All shared vertices of the rooted fork lie in one orbit and only five points remain. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace RootedFork := by
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨{root, fork false, fork true, tip false, tip true, shared 0}, by simp, ?_⟩
  rintro (_ | i | i | n)
  · exact ⟨root, by simp, Homeomorph.refl _, rfl⟩
  · exact ⟨fork i, by cases i <;> simp, Homeomorph.refl _, rfl⟩
  · exact ⟨tip i, by cases i <;> simp, Homeomorph.refl _, rfl⟩
  · refine ⟨shared 0, by simp, permute (Equiv.swap 0 n), ?_⟩
    change shared (Equiv.swap 0 n 0) = shared n
    rw [Equiv.swap_apply_left]

end TopologyByExample.RootedFork
