/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianLevels
import Mathlib.Tactic.TypeStar

/-!
# The actions on successive levels of a countable ordinal sum

The order automorphisms of the finite levels act independently and
account for every homeomorphism of the sum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Function

namespace TopologyByExample.Levels

variable {A : ℕ → Type*} [∀ i, PartialOrder (A i)]

/-- Evaluate a family of order automorphisms on the corresponding levels. -/
def applyAt (g : ∀ i, A i ≃o A i) : Levels A → Levels A
  | ⟨i, x⟩ => point i (g i x)

theorem continuous_applyAt (g : ∀ i, A i ≃o A i) :
    Continuous (applyAt g) := by
  apply Topology.IsLowerSet.monotone_iff_continuous.mp
  rintro _ _ (⟨x, y, h⟩ | ⟨x, y, h⟩)
  · exact Sigma.Lex.left _ _ h
  · exact Sigma.Lex.right _ _ ((g _).monotone h)

/-- Homeomorphism given by an automorphism on each level. -/
def act (g : ∀ i, A i ≃o A i) : Levels A ≃ₜ Levels A where
  toFun := applyAt g
  invFun := applyAt fun i ↦ (g i).symm
  left_inv := by
    rintro ⟨i, x⟩
    exact congrArg (point i) ((g i).symm_apply_apply x)
  right_inv := by
    rintro ⟨i, x⟩
    exact congrArg (point i) ((g i).apply_symm_apply x)
  continuous_toFun := continuous_applyAt _
  continuous_invFun := continuous_applyAt _

@[simp] theorem act_point (g : ∀ i, A i ≃o A i) (i : ℕ) (x : A i) :
    act g (point i x) = point i (g i x) := rfl

theorem act_injective : Injective (act (A := A)) := by
  intro g h he
  funext i
  exact OrderIso.ext <| funext fun x ↦ point_injective i
    (congrArg (fun e : Levels A ≃ₜ Levels A ↦ e (point i x)) he)

theorem iterate_act (g : ∀ i, A i ≃o A i) (i : ℕ) (x : A i) (n : ℕ) :
    (act g : Levels A → Levels A)^[n] (point i x) =
      point i ((g i : A i → A i)^[n] x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, act_point, iterate_succ_apply']

variable [∀ i, Finite (A i)]

private theorem on_level (e : Levels A ≃ₜ Levels A) (i : ℕ) (x : A i) :
    ∃ y : A i, e (point i x) = point i y := by
  have he : index (e (point i x)) = i := index_image _ _
  generalize e (point i x) = z at *
  obtain ⟨j, y⟩ := z
  change j = i at he
  subst j
  exact ⟨y, rfl⟩

/-- All homeomorphisms are obtained by specifying actions on the levels. -/
theorem act_surjective : Surjective (act (A := A)) := by
  intro e
  choose g hg using on_level e
  choose h hh using on_level e.symm
  let t (i) : A i ≃o A i :=
    { toFun := g i
      invFun := h i
      left_inv := fun x ↦ point_injective i (by rw [← hh, ← hg, e.symm_apply_apply])
      right_inv := fun x ↦ point_injective i (by rw [← hg, ← hh, e.apply_symm_apply])
      map_rel_iff' := by
        intro x y
        change g i x ≤ g i y ↔ x ≤ y
        rw [← same, ← same, ← hg, ← hg]
        exact e.isInducing.specializes_iff }
  refine ⟨t, Homeomorph.ext ?_⟩
  rintro ⟨i, x⟩
  exact (hg i x).symm

end TopologyByExample.Levels
