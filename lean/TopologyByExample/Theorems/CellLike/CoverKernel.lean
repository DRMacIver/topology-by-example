/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BasisCover

/-!
# Minimum degree in the kernel of a free cover

In the lowest degree every nonzero contribution is an identity
operation applied to a generator. Thus the linear section on the
chosen basis fills that whole degree, and the projection there
is injective.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Stable

variable {P : Generators} {p q n : ℕ} (U : P.Stable)

theorem gen_range (i : U.cover.I) {p : ℕ} (h : U.cover.deg i = p)
    (a : SqOp (U.cover.deg i) p) :
    U.cover.apply a (U.cover.gen i) ∈ LinearMap.range (U.sectionAt p) := by
  subst p
  rcases SqOp.diagonal a with rfl | rfl
  · rw [apply_zero]
    exact Submodule.zero_mem _
  · rw [apply_id]
    exact ⟨U.basis i.1 i.2, U.section_basis i.2⟩

theorem section_surjective (h : U.cover.Starts p) : Surjective (U.sectionAt p) := by
  intro x
  rw [← expansion x]
  change _ ∈ LinearMap.range (U.sectionAt p)
  apply Submodule.sum_mem
  intro i hi
  exact U.gen_range i (le_antisymm (mem_active.mp hi) (h i)) (x i)

theorem projection_injective (h : U.cover.Starts p) : Injective (U.projection.atDegree p) := by
  intro x y he
  obtain ⟨a, rfl⟩ := U.section_surjective h x
  obtain ⟨b, rfl⟩ := U.section_surjective h y
  rw [U.projection_section, U.projection_section] at he
  exact congrArg (U.sectionAt _) (Subtype.ext he)

theorem kernel_below (h : U.cover.Starts p) (hq : q < p + 1) :
    (ker U.projection).part q = ⊥ := by
  exact LinearMap.ker_eq_bot.mpr
    (U.projection_injective (fun i ↦ (Nat.le_of_lt_succ hq).trans (h i)))

theorem kernel_starts (h : U.cover.Starts p) :
    (ker U.projection).cover.Starts (p + 1) :=
  (ker U.projection).cover_starts (fun _ ↦ U.kernel_below h)

end Generators.Stable

end TopologyByExample.CellLike
