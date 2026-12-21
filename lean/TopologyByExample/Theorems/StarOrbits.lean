/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointStar
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphism orbits of a star of pointed copies

Permuting the branch numbers and applying the same homeomorphism to both
coordinates on every branch suffices to move any unmarked point to any
other when the underlying space is strongly two-homogeneous. A marked
point and the hub complete the list of representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.PointStar

variable {X : Type*}

private def renumber (σ : Equiv.Perm ℕ) : PointStar X → PointStar X
  | hub => hub
  | branch i x => branch (σ i.1, i.2) x

variable [TopologicalSpace X]

private theorem continuous_renumber (σ : Equiv.Perm ℕ) :
    Continuous (renumber σ : PointStar X → PointStar X) :=
  continuous_def.mpr fun _ h ↦ ⟨fun i ↦ h.1 (σ i.1, i.2), fun i ↦ h.2 (σ i.1, i.2)⟩

private def permute (σ : Equiv.Perm ℕ) : PointStar X ≃ₜ PointStar X where
  toFun := renumber σ
  invFun := renumber σ.symm
  left_inv := by rintro (_ | ⟨⟨i, p⟩, x⟩) <;> simp [renumber]
  right_inv := by rintro (_ | ⟨⟨i, p⟩, x⟩) <;> simp [renumber]
  continuous_toFun := continuous_renumber _
  continuous_invFun := continuous_renumber _

private theorem move_branch (n : ℕ) {a b p x : X} (e : X ≃ₜ X) (hp : e a = p) (hx : e b = x) :
    ∃ g : PointStar X ≃ₜ PointStar X, g (branch (0, a) b) = branch (n, p) x := by
  refine ⟨(congr e).trans (permute (Equiv.swap 0 n)), ?_⟩
  change branch (Equiv.swap 0 n 0, e a) (e b) = _
  rw [Equiv.swap_apply_left, hp, hx]

/-- The hub, one marked point and one unmarked point meet every orbit. -/
theorem finitelyManyOrbits [Nontrivial X] [StronglyTwoHomogeneousSpace X] :
    FinitelyManyOrbitsSpace (PointStar X) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨{hub, branch (0, a) a, branch (0, a) b}, by simp, ?_⟩
  rintro (_ | ⟨⟨n, p⟩, x⟩)
  · exact ⟨hub, by simp, Homeomorph.refl _, rfl⟩
  rcases eq_or_ne p x with rfl | hpx
  · obtain ⟨y, hy⟩ := exists_ne p
    obtain ⟨e, he, _⟩ := StronglyTwoHomogeneousSpace.out a b p y hab hy.symm
    exact ⟨branch (0, a) a, by simp, move_branch n e he he⟩
  · obtain ⟨e, he, hf⟩ := StronglyTwoHomogeneousSpace.out a b p x hab hpx
    exact ⟨branch (0, a) b, by simp, move_branch n e he hf⟩

/-- For a finite space, use every ordered pair of points with branch number zero. -/
theorem finitelyManyOrbits_of_finite [Finite X] :
    FinitelyManyOrbitsSpace (PointStar X) := by
  let f : X × X → PointStar X := fun p ↦ branch (0, p.1) p.2
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨insert hub (Set.range f), (Set.finite_range f).insert _, ?_⟩
  rintro (_ | ⟨⟨n, p⟩, x⟩)
  · exact ⟨hub, Set.mem_insert _ _, Homeomorph.refl _, rfl⟩
  · exact ⟨f (p, x), Set.mem_insert_of_mem _ (Set.mem_range_self _),
      move_branch n (Homeomorph.refl X) rfl rfl⟩

end TopologyByExample.PointStar
