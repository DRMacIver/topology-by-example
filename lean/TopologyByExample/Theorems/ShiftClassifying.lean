/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftGroup
public import TopologyByExample.Theorems.ShiftHomology
public import TopologyByExample.Theorems.CyclicEuler
import TopologyByExample.Theorems.TinyBundle071

/-!
# Classifying spaces of the shift group

The same fundamental group calculation applies to finite, eventual and
block labellings. The action on the labels enters only through the
identification of the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies.Gates

/-- The three generators and their inverses give only countably many words. -/
theorem countable : Countable G := by
  unfold G
  exact (SatD.countable_closure_subgroup (by simp)).to_subtype

variable {X : Type} [TopologicalSpace X]
  (h : ∀ x : X, Nonempty (G ≃* FundamentalGroup X x))

include h

/-- The images of the three generators generate the fundamental group. -/
theorem fg_fundamentalGroup : FinitelyGeneratedFundamentalGroupSpace X := by
  have := fg
  constructor
  intro x
  obtain ⟨e⟩ := h x
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Transport the nontrivial involution to the fundamental group. -/
theorem not_torsionFree [Nonempty X] : ¬TorsionFreeFundamentalGroupSpace X := by
  intro ht
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨e⟩ := h x
  obtain ⟨g, hg, hs⟩ := torsion
  apply hg
  apply e.injective
  rw [map_one]
  apply ht.out _ _ 2 (by decide)
  rw [← map_pow, sq, hs, map_one]

variable [PathConnectedSpace X] [AsphericalSpace X]

/-- The integral homology is that of a circle. -/
theorem circle_homology : Nonempty (SingularHomology ℤ X 1 ≃ₗ[ℤ] ℤ) ∧
    ∀ n, Subsingleton (SingularHomology ℤ X (n + 2)) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨e⟩ := h x
  exact ⟨shift_first x e extension, shift_higher x e extension⟩

/-- The two nonzero degrees are both infinite cyclic. -/
theorem homology_properties : FinitelyGeneratedHomologySpace X ∧
    TorsionFreeHomologySpace X := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨e⟩ := h x
  exact shift_homology x e extension

end TopologyByExample.Copies.Gates
