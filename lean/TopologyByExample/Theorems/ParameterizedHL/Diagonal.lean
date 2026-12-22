/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Cofinite

/-!
# Positive diagonals for ideals on the natural numbers

A diagonal is a sequence of choices in which each point determines
a set containing all later points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.ParameterizedHL

open Set Filter

/-- A diagonal for a sequence of sets of natural numbers. -/
def Diagonal (R : ℕ → Set ℕ) (A : Set ℕ) : Prop :=
  A ⊆ R 0 ∧ ∀ x ∈ A, ∀ y ∈ A, x < y → y ∈ R (x + 1)

/-- The ideal hypotheses for positive level selection. Only a single reservoir
needs to be positive, so the whole space need not be assumed positive separately. -/
structure DiagonalIdeal (I : Set (Set ℕ)) : Prop where
  /-- Subsets of small sets are small. -/
  lower : ∀ ⦃s t : Set ℕ⦄, s ⊆ t → t ∈ I → s ∈ I
  /-- Unions of two small sets are small. -/
  union : ∀ ⦃s t : Set ℕ⦄, s ∈ I → t ∈ I → s ∪ t ∈ I
  /-- Finite sets are small. -/
  finite : ∀ s : Set ℕ, s.Finite → s ∈ I
  /-- Every decreasing sequence of positive sets admits a positive diagonal. -/
  diagonal : ∀ R : ℕ → Set ℕ, Antitone R → (∀ n, R n ∉ I) → ∃ A ∉ I, Diagonal R A

/-- A free ultrafilter containing a prescribed positive set and avoiding the ideal. -/
theorem DiagonalIdeal.support {I : Set (Set ℕ)} (h : DiagonalIdeal I)
    {S : Set ℕ} (hs : S ∉ I) :
    ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ S ∈ U ∧ ∀ V ∈ U, V ∉ I := by
  let F : Filter ℕ := {
    sets := {A | S \ A ∈ I}
    univ_sets := h.finite _ (by simp)
    sets_of_superset := fun ha hab ↦ h.lower (sdiff_subset_sdiff_right hab) ha
    inter_sets := by
      intro A B ha hb
      apply h.lower _ (h.union ha hb)
      rintro x ⟨hx, hab⟩
      by_cases h' : x ∈ A
      · exact .inr ⟨hx, fun h'' ↦ hab ⟨h', h''⟩⟩
      exact .inl ⟨hx, h'⟩ }
  have : F.NeBot := by
    apply neBot_iff.mpr
    intro he
    have hn : ∅ ∈ F := by rw [he]; trivial
    change S \ ∅ ∈ I at hn
    exact hs (by simpa using hn)
  let U := Ultrafilter.of F
  have hu : (U : Filter ℕ) ≤ F := Ultrafilter.of_le _
  refine ⟨U, fun V hv ↦ hu ?_, hu (h.finite (S \ S) (by simp)), ?_⟩
  · exact h.finite (S \ V) ((mem_cofinite.mp hv).subset fun _ hx ↦ hx.2)
  intro V hV hi
  have hm : Vᶜ ∈ F := h.lower (s := S \ Vᶜ) (fun _ hx ↦ by_contra fun he ↦ hx.2 he) hi
  exact Ultrafilter.compl_notMem_iff.mpr hV (hu hm)

end TopologyByExample.ParameterizedHL
