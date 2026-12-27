/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Induction

/-!
# Noetherian bases of locally small regular spaces

Soukup and Szentmiklóssy, Theorems 2.10 and 1.1 of arXiv:2512.10854.
A fixed bound on the size of one open neighborhood at every point suffices
if no strongly inaccessible cardinal is at most that bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase


variable (X : Type) [TopologicalSpace X] [RegularSpace X] [T1Space X]

/-- In a regular T₁ space with open neighborhoods of uniformly bounded size below
every inaccessible cardinal, there is a Noetherian base of regular open sets. -/
theorem locally_bounded {μ : Cardinal.{0}}
    (hm : ∀ κ, IsInaccessible κ → μ < κ)
    (h : ∀ x : X, ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ #U ≤ μ) :
    HasOuter (univ : Set X) := by
  obtain ⟨G⟩ := exists_decomposition X
  apply (((G.below_outer μ hm).union (G.level_outer μ)).union (isolated_outer univ)).mono
  intro x _
  by_cases hi : x ∈ isolated univ
  · exact Or.inr hi
  obtain ⟨U, hx, hu, hs⟩ := h x
  obtain ⟨V, hv, hxv, ht⟩ := regular_inside hu hx
  have he : G.traceAt x ≤ μ := (G.traceAt_le hv hxv).trans
    ((G.trace_le V).trans ((mk_le_mk_of_subset (subset_closure.trans ht)).trans hs))
  exact Or.inl (he.lt_or_eq.imp (fun h ↦ ⟨hi, h⟩) fun h ↦ ⟨hi, h⟩)

/-- Every regular T₁ space of cardinality below every strongly inaccessible cardinal
has a base with no infinite strictly increasing chain. -/
theorem below_inaccessible (h : ∀ κ, IsInaccessible κ → #X < κ) :
    ∃ F, TopologicalSpace.IsTopologicalBasis (F : Set (Set X)) ∧
      ¬ ∃ s : ℕ → Set X, (∀ n, s n ∈ F) ∧ ∀ n, s n ⊂ s (n + 1) :=
  (locally_bounded X h fun x ↦ ⟨univ, mem_univ x, isOpen_univ, mk_univ.le⟩).basis


end TopologyByExample.NoetherianBase
