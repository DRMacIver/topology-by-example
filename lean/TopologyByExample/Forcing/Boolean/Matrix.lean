/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Forcing.Boolean.CCC
public import TopologyByExample.Forcing.Boolean.Cardinals

/-!
# A ccc matrix cannot cover too many columns

A Boolean-valued function can assign positive weight to only countably many
outputs for each input. This is the cardinal preservation argument for ccc
forcing. It also gives lower bounds on the number of reals, without assuming
regularity of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

open Cardinal

namespace BooleanCCC

variable {B : Type u} [CompleteBooleanAlgebra B] {I J : Type v}

/-- A pairwise disjoint family is supported on countably many indices.
The family need not be injective at its zero entries. -/
theorem countable_support (h : BooleanCCC B) (f : I → B)
    (hd : Pairwise fun i j => Disjoint (f i) (f j)) :
    {i | f i ≠ ⊥}.Countable := by
  apply Set.countable_of_injective_of_countable_image (f := f)
  · intro i hi j _ he
    by_contra hij
    exact hi ((hd hij).eq_bot_of_le he.le)
  · apply h
    · rintro _ ⟨_, hi, rfl⟩
      exact hi
    · rintro _ ⟨i, _, rfl⟩ _ ⟨j, _, rfl⟩ hne
      exact hd (ne_of_apply_ne _ hne)

/-- Some column of a matrix of disjoint alternatives is identically zero if
the number of columns is uncountable and strictly exceeds the number of rows. -/
theorem missed (h : BooleanCCC B) (a : I → J → B)
    (hd : ∀ i, Pairwise fun j k => Disjoint (a i j) (a i k))
    (hs : #I < #J) (hj : ℵ₀ < #J) : ∃ j, ∀ i, a i j = ⊥ := by
  let s (i : I) := {j | a i j ≠ ⊥}
  have hu : #(⋃ i, s i) ≤ max ℵ₀ (#I) :=
    (mk_iUnion_le s).trans (mul_le_of_le (le_max_left _ _) (le_max_right _ _)
      (ciSup_le' fun i => (h.countable_support _ (hd i)).le_aleph0.trans (le_max_left _ _)))
  by_contra! hmiss
  have he : (⋃ i, s i) = Set.univ := Set.eq_univ_of_forall fun j =>
    Set.mem_iUnion.mpr (hmiss j)
  rw [he, mk_univ] at hu
  exact (max_lt hj hs).not_ge hu

/-- The Boolean value of surjectivity vanishes, even for a partial function. -/
theorem no_surjection (h : BooleanCCC B) (a : I → J → B)
    (hd : ∀ i, Pairwise fun j k => Disjoint (a i j) (a i k))
    (hs : #I < #J) (hj : ℵ₀ < #J) : (⨅ j, ⨆ i, a i j) = ⊥ := by
  obtain ⟨j, hmiss⟩ := h.missed a hd hs hj
  exact bot_unique (iInf_le_of_le j (iSup_le fun i => (hmiss i).le))

end BooleanCCC

end TopologyByExample.Forcing
