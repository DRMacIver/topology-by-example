/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.fin_equals_power_iff_finite: finite subsets against the power set

The item is a remark in the main text: the family of finite subsets of a set `A` coincides with the
power set of `A` exactly when `A` is finite. The glossary's `finSets A` is a family of `Finset`s,
while the power set consists of `Set`s, so the comparison is made through the coercion from finite
sets to sets. The statement says that the image of `finSets A` under this coercion is
`Set.powerset A` if and only if `A.Finite`.

The reading chosen identifies a finite set with its underlying set, which is the only way to compare
the two families as the book does. No degenerate-case hypothesis is added: the statement holds for
every set, including the empty one.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.fin_equals_power_iff_finite. The finite subsets of `A`, viewed as sets, exhaust
the power set of `A` exactly when `A` is finite. -/
theorem fin_image_eq_powerset_iff_finite {α : Type u} (A : Set α) :
    (fun x : Finset α => (x : Set α)) '' finSets A = Set.powerset A ↔ A.Finite := by
  constructor
  · intro h
    -- The whole set `A` is a subset of itself, so it lies in the power set and hence in the image.
    have hA : A ∈ Set.powerset A := Set.mem_powerset subset_rfl
    rw [← h] at hA
    obtain ⟨x, hx, hxA⟩ := hA
    rw [← hxA]
    exact x.finite_toSet
  · intro hA
    ext B
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact Set.mem_powerset hx
    · intro hB
      have hBA : B ⊆ A := (Set.mem_powerset_iff _ _).mp hB
      have hBfin : B.Finite := hA.subset hBA
      refine ⟨hBfin.toFinset, ?_, by simp⟩
      show ((hBfin.toFinset : Finset α) : Set α) ⊆ A
      rw [Set.Finite.coe_toFinset]
      exact hBA

end Halbeisen
