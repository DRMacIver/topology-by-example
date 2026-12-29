/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.Schedule
public import TopologyByExample.Theorems.GammaSelection

/-!
# Selections from open families allowing a whole-space member

Extract a point-cofinite sequence in each family, then use the indexed
diagonal principle for γ-sets. When an open region witnesses each choice,
repeating a basis ensures that residual tuples see infinitely many regions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

private theorem one_row (hg : OmegaGamma X) {P : Set (Set X)}
    (ho : ∀ A ∈ P, IsOpen A) (hc : ∀ F : Finset X, ∃ A ∈ P, (F : Set X) ⊆ A) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ P) ∧ ∀ x, ∀ᶠ n in atTop, x ∈ U n := by
  by_cases hu : univ ∈ P
  · exact ⟨fun _ ↦ univ, fun _ ↦ hu, fun _ ↦ Eventually.of_forall fun _ ↦ mem_univ _⟩
  obtain ⟨Q, hq, hQ⟩ := hg P (mem_omegaCovers_of_forall_finset_subset ho hu hc)
  obtain ⟨U, hm, hi⟩ := hQ.2.exists_injective_seq
  refine ⟨U, fun n ↦ hq (hm n), fun x ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  exact ((hQ.2.finite_missing x).preimage hi.injOn).subset fun n hn ↦ ⟨hm n, hn⟩

/-- From each open family covering finite sets choose one member,
so that each point belongs to all but finitely many choices. -/
theorem indexed_gamma (hg : OmegaGamma X) (P : ℕ → Set (Set X))
    (ho : ∀ n A, A ∈ P n → IsOpen A)
    (hc : ∀ n (F : Finset X), ∃ A ∈ P n, (F : Set X) ⊆ A) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ P n) ∧ ∀ x, ∀ᶠ n in atTop, x ∈ U n := by
  choose V hm hv using fun n ↦ one_row hg (ho n) (hc n)
  obtain ⟨f, hf⟩ := isEventualSelectionSet_univ_of_omegaGamma hg V
    (fun n k ↦ ho n _ (hm n k)) (fun x _ n ↦ hv n x)
  exact ⟨fun n ↦ V n (f n), fun n ↦ hm n (f n), fun x ↦ hf x (mem_univ _)⟩

/-- A sequence of open refinements of a cofinally repeated basis
contains a residual set of points infinitely often. -/
theorem residual_many {B W : ℕ → Set X}
    (hb : ∀ U : Set X, IsOpen U → U.Nonempty → ∀ m, ∃ n ≥ m, B n ⊆ U)
    (ho : ∀ n, IsOpen (W n)) (hn : ∀ n, (W n).Nonempty) (hs : ∀ n, W n ⊆ B n) :
    ∀ᶠ x in residual X, ∀ m, ∃ n ≥ m, x ∈ W n := by
  refine eventually_countable_forall.mpr fun m ↦ ?_
  have hd : Dense (⋃ n ≥ m, W n) := by
    rw [dense_iff_inter_open]
    intro U hu hU
    obtain ⟨n, hm, hsub⟩ := hb U hu hU m
    obtain ⟨x, hx⟩ := hn n
    exact ⟨x, hsub (hs n hx), mem_iUnion₂.mpr ⟨n, hm, hx⟩⟩
  have hu : IsOpen (⋃ n ≥ m, W n) := isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho n
  filter_upwards [residual_of_dense_open hu hd] with x hx
  obtain ⟨n, hm, hw⟩ := mem_iUnion₂.mp hx
  exact ⟨n, hm, hw⟩

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
