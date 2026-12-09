/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# The specialization order of an order-compatible topology

Two small facts about the specialization preorder `SpmAndArxivSurveys.SpecLe` (where `SpecLe x y`
means `x ∈ closure {y}`), used for the strong `d`-space counterexamples of this directory.

* `specLe_iff_le`: if every open set of a topology on a preorder is an upper set, and the
  complement of every principal down-set `Set.Iic y` is open, then `SpecLe x y ↔ x ≤ y`.
* `specLe_pi`: in a product space the specialization preorder is computed coordinatewise.

Both are standard and are used without comment in the paper of Jin, Miao and Li
(arXiv:2109.11299, preprint), Section 3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.StrongD

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- On a preorder whose opens are upper sets and in which every `(Set.Iic y)ᶜ` is open, the
specialization preorder is the given order. -/
theorem specLe_iff_le {α : Type*} [Preorder α] [TopologicalSpace α]
    (hup : ∀ U : Set α, IsOpen U → IsUpperSet U) (hc : ∀ y : α, IsOpen (Iic y)ᶜ) {x y : α} :
    SpecLe x y ↔ x ≤ y := by
  constructor
  · intro h
    have hcl : IsClosed (Iic y) := isOpen_compl_iff.1 (hc y)
    exact closure_minimal (singleton_subset_iff.2 (le_refl y)) hcl h
  · intro h
    rw [SpecLe, mem_closure_iff]
    intro U hU hxU
    exact ⟨y, hup U hU h hxU, rfl⟩

/-- In a product space the specialization preorder is coordinatewise. -/
theorem specLe_pi {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)] {f g : ∀ i, X i} :
    SpecLe f g ↔ ∀ i, SpecLe (f i) (g i) := by
  simp only [SpecLe, ← specializes_iff_mem_closure]
  exact specializes_pi

end TopologyByExample.OpenProblems.Solutions.StrongD
